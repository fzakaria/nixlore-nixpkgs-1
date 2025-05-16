From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 13:44:45 +0000
Message-ID: <407629.c2886772414@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#issuecomment-2886772414
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this hook to `brscan5` does fail loud and clear:
```
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
Executing udevCheckPhase
Configuration file /nix/store/6bh2vb0j6apxnvw07xxxsbxwnx3g246a-brscan5-1.3.1-0/etc/udev/rules.d/49-brother-mfp-brscan5-1.0.2-2.rules is marked executable. Please remove executable permission bits. Proceeding anyway.
/nix/store/6bh2vb0j6apxnvw07xxxsbxwnx3g246a-brscan5-1.3.1-0/etc/udev/rules.d/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'.
/nix/store/6bh2vb0j6apxnvw07xxxsbxwnx3g246a-brscan5-1.3.1-0/etc/udev/rules.d/49-brother-mfp-brscan5-1.0.2-2.rules: udev rules check failed.

1 udev rules files have been checked.
  Success: 0
  Fail:    1
  ```
