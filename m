From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: URL not present anymore
Date: Sun, 09 Mar 2025 18:14:52 +0000
Message-ID: <351131.c2708997562@nixpkgs.nixlore.dev>
In-Reply-To: <351131@nixpkgs.nixlore.dev>
References: <351131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351131#issuecomment-2708997562
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, found out what the command to reproduce this error is:

```shell
❯ nix --offline --refresh --print-build-logs run nixpkgs-unstable#legacyPackages.x86_64-darwin.hello
bootstrap-tools> Unpacking the bootstrap tools...
signing-utils> Running phase: patchPhase
signing-utils> Running phase: installPhase
bash52> trying https://tarballs.nixos.org/sha256/0b6lcwzm7v5bzjiwaz2c8n5aj77w8ckhp2vwk4v3zsdq3z70gc9g
bash52> trying https://tarballs.nixos.org/sha256/0x9hc4silzl4d3zw4p43i5dm7w86k50j47f87lracwfgwy3z8f2i
bash52> trying https://tarballs.nixos.org/sha256/0fdbhvs9dkf4knncifh98a76q4gylhyvfrffq5p9q3ag5q58jap1
bash52> trying https://tarballs.nixos.org/sha256/15d7rddj6spwc1fy997lxx6zvzq0zbxgf2h20mhi4wgp5nzbglf2
[...]
error: builder for '/nix/store/y04ifbkpmlmmif13nzslzh53gj07rm7g-macOS-SDK-11.3.drv' failed with exit code 1;
       last 19 log lines:
       >
       > trying https://web.archive.org/web/20250210235110/https://swcdn.apple.com/content/downloads/02/62/071-54303-A_EU2CL1YVT7/943i95dpeyi2ghlnj2mgyq3t202t5gf18b/CLTools_macOSNMOS_SDK.pkg
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 400
       > error: cannot download macOS-SDK-11.3 from any mirror
       For full logs, run 'nix log /nix/store/y04ifbkpmlmmif13nzslzh53gj07rm7g-macOS-SDK-11.3.drv'.
```

Actually, the apple url seems to works fine:

```shell
❯ curlie head https://swcdn.apple.com/content/downloads/02/62/071-54303-A_EU2CL1YVT7/943i95dpeyi2ghlnj2mgyq3t202t5gf18b/CLTools_macOSNMOS_SDK.pkg
HTTP/1.1 200 OK
```

while the  archive.org url errors out:

```shell
❯ curlie head https://web.archive.org/web/20250210235110/https://swcdn.apple.com/content/downloads/02/62/071-54303-A_EU2CL1YVT7/943i95dpeyi2ghlnj2mgyq3t202t5gf18b/CLTools_macOSNMOS_SDK.pkg
HTTP/2 400 
```
Not quite sure what is happening there, but it seems the archive process did not work?
