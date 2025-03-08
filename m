From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: URL not present anymore
Date: Sat, 08 Mar 2025 13:44:35 +0000
Message-ID: <351131.c2708292685@nixpkgs.nixlore.dev>
In-Reply-To: <351131@nixpkgs.nixlore.dev>
References: <351131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351131#issuecomment-2708292685
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I've re-tried against nixpkgs-unstable and got maybe a bit further?

Now it fails with this error:

```shell
error: builder for '/nix/store/y04ifbkpmlmmif13nzslzh53gj07rm7g-macOS-SDK-11.3.drv' failed with exit code 1;
       last 19 log lines:
       >
       > trying https://web.archive.org/web/20250210235110/https://swcdn.apple.com/content/downloads/02/62/071-54303-A_EU2CL1YVT7/943i95dpeyi2ghlnj2mgyq3t202t5gf18b/CLTools_macOSNMOS_SDK.pkg
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > error: cannot download macOS-SDK-11.3 from any mirror
       For full logs, run 'nix log /nix/store/y04ifbkpmlmmif13nzslzh53gj07rm7g-macOS-SDK-11.3.drv'.
```

Trying to reproduce this, but after the initial failure it seems to work?
