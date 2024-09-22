From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sunshine: fix test
Date: Sun, 22 Sep 2024 20:26:02 +0000
Message-ID: <342813.c2366950691@nixpkgs.nixlore.dev>
In-Reply-To: <342813@nixpkgs.nixlore.dev>
References: <342813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342813#issuecomment-2366950691
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghpzin does this work for you locally as-is? for me to get this to complete, I had to add one additional check to try to ensure that the screen sharing session had begun before looking for `ABC` -- I did the below but it's probably not the only choice.
```
@@ -68,6 +68,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     # connect to sunshine from moonlight and look for the words
     moonlight.execute("moonlight --video-decoder software stream sunshine 'Desktop' >&2 & disown")
+    moonlight.wait_for_console_text("Dropping window event during flush")
     moonlight.wait_for_text("ABC")
   '';
 })
```
If I add this the test completes for me in ~25 seconds -- if not, it generally still completes, but takes 5 minutes.

Even with this change I've still gotten `Incorrect PIN` at least once though, but it's not consistent -- I can run it 10 times and have no failures. Wonder if it's a timing issue -- maybe adding a sleep in between `moonlight.wait_for_console_text("Executing request.*pair")` and `sunshine.succeed("curl --fail --insecure -u sunshine:sunshine -d '{\"pin\": \"1234\"}' https://localhost:47990/api/pin")` would help? Wish the failure was reproducible though.

Thanks for taking a look at this -- hadn't caught the failure yet.
