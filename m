From: "sigmonsays" <sigmonsays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_distrobox_1.5.0.2_=E2=86=92_1.6.0.1?=
Date: Tue, 30 Jan 2024 13:14:48 +0000
Message-ID: <284999.c1916823616@nixpkgs.nixlore.dev>
In-Reply-To: <284999@nixpkgs.nixlore.dev>
References: <284999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284999#issuecomment-1916823616
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to build 1.6.0.1 via overrieAttrs and it did not work, For the record 
```nix
{
  config,
  lib,
  pkgs,
  ...
}:
pkgs.distrobox.overrideAttrs (final: prev: {
  pname = "distrobox";
  version = "1.6.0.1";
  src = pkgs.fetchFromGitHub {
    owner = "89luca89";
    repo = final.pname;
    rev = final.version;
    hash = "sha256-UWrXpb20IHcwadPpwbhSjvOP1MBXic5ay+nP+OEVQE4=";
  };
})
``` 

however, the derivation builds but any attempt to 'distrobox enter' results in an error about entrypoint not being found

example
```
distrobox enter ub2
 Error: could not start entrypoint.
{"msg":"exec container process (missing dynamic library?) `/usr/bin/entrypoint`: No such file or directory","level":"error","time":"2024-01-29T22:30:29.199534Z"}
```
