From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sunshine: fix test
Date: Sun, 22 Sep 2024 21:15:28 +0000
Message-ID: <342813.c2366967706@nixpkgs.nixlore.dev>
In-Reply-To: <342813@nixpkgs.nixlore.dev>
References: <342813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342813#issuecomment-2366967706
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does complete, but slowly for me too.
Adding `wait_for_console_text` to only start doing OCR after window is visible might be a good idea. Will add it in a bit, thank you.
I assume without it just 1 iteration of `tesseract` with no window visible might block for minutes (my laptop is not that beefy, so I do not have a point to compare how slow/fast it is).

---

Still can't track down why `Incorrect PIN` happens either.
Iirc already tried with `sunshine.sleep(10)` between commands and got that error once.
Will try adding even more time, sleep for both machines or in different places.

I have run test locally with some modification (to fail early) in a loop 132 times and 9 of them had this error, did not manage to find anything in logs indicating why it happens so far.
Just that it seems to come from `moonlight-qt` here:
https://github.com/moonlight-stream/moonlight-qt/blob/17a25484805ef927ad7c1b2906f885ee26eda928/app/backend/nvpairingmanager.cpp#L319
Might patch it to add some debug prints if nothing else helps.

Thought maybe `curl` somehow returns something in response with error, but still responds with non-error status-code and current test does not show what it responds with.
But `curl` response looks the same in both cases - `{"status":"true"}`.

Error:
```text
(finished: waiting for Executing request.*pair to appear on console, in 15.96 seconds)
sunshine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
sunshine #                                  Dload  Upload   Total   Spent    Left  Speed
moonlight # 00:00:14 - Qt Info: Executing request: "http://sunshine:47989/pair?uniqueid=0123456789ABCDEF&u
uid=bdcc558d4d0549769b9c5216460dc66b&devicename=roth&updateState=1&clientchallenge=a04b1311112d3e09dbe603d
6a33b8f65"
sunshine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0100    40  100
 25  100    15    357    214 --:--:-- --:--:-- --:--:--   597
sunshine: (0, '{\n    "status": "true"\n}\n')
moonlight # 00:00:14 - Qt Info: Executing request: "http://sunshine:47989/pair?uniqueid=0123456789ABCDEF&u
uid=a3e6fba885cf4a5eb967d34abe53df2f&devicename=roth&updateState=1&serverchallengeresp=eb6ae13ba0a6240f839
3b1083aa35bb0d71ef9cda764e6eb752e863e5698d40d"
moonlight # 00:00:14 - Qt Critical: Incorrect PIN
moonlight # 00:00:14 - Qt Info: Executing request: "http://sunshine:47989/unpair?uniqueid=0123456789ABCDEF&uuid=90b2b839342140a2b13974cfe2d54752"
```

No error:
```text
(finished: waiting for Executing request.*pair to appear on console, in 22.86 seconds)
sunshine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
sunshine #                                  Dload  Upload   Total   Spent    Left  Speed
moonlight # 00:00:20 - Qt Info: Executing request: "http://sunshine:47989/pair?uniqueid=0123456789ABCDEF&u
uid=936d787ec7f343babc111c98f1858099&devicename=roth&updateState=1&clientchallenge=e95483702fe65e2d9c396f2
5af921874"
sunshine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0100    40  100
 25  100    15    329    197 --:--:-- --:--:-- --:--:--   547
sunshine: (0, '{\n    "status": "true"\n}\n')
moonlight # 00:00:20 - Qt Info: Executing request: "http://sunshine:47989/pair?uniqueid=0123456789ABCDEF&u
uid=6d6306b9c6af412193dc50a6f320d264&devicename=roth&updateState=1&serverchallengeresp=b88e4fdde15bf3c6f3e
f7795f25e71be5f64e793313f21d32a8332eb57d0b649"
moonlight # 00:00:20 - Qt Info: Executing request: "http://sunshine:47989/pair?uniqueid=0123456789ABCDEF&u
uid=6a986f25918c4d869186e3c912982290&devicename=roth&updateState=1&clientpairingsecret=4cad44d6acf1c7006ce
950b28e52312916ed3737f1c8411b6eabde9bb7fdf4c513245a773fcf746dc82701acb0ae706871e752fef4db9c7d08635bb5f930d
5c531e6f19b9228d729ed6008722e1c22b78ccdefe7cb7be66a398b39c601877cc6a5c2c78b9b84603680de9b091f1dc7fc3de960b
fc7549fa38487a753fd9b839dc7516b07c84100d3e4bd31afa01c48d72bff08db9266cc800fc02507c275774e1c5e607fed0615d71
e2b567ca31525f83056734df611d6cdb00207e414f68ba27af533bddbfc41bd19a23c09b11ebcfaffab11d034bf5fc23cf9e198e88
4ae31715848ff38f8e0d982dee20e73486a49c079bba3219a9bb6fd8008441daf0f2b840b1de7ee7f163d2420b68d84d07ea9"
moonlight # 00:00:20 - Qt Info: Executing request: "https://sunshine:47984/pair?uniqueid=0123456789ABCDEF&uuid=1aae875fd9284534b9a9d252c2d7dbb7&devicename=roth&updateState=1&phrase=pairchallenge"
```

There might be something in full `curl -v` output too, I might try before patching `moonlight-qt`

---

PS also modifying test to catch that error is quite difficult, because seemingly adding `timeout` in `wait_for_console_text` breaks it (it never fires even if message appears in logs).
