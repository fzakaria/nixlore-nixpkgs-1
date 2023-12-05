From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: remove
Date: Tue, 05 Dec 2023 02:43:43 +0000
Message-ID: <264250.c1839904974@nixpkgs.nixlore.dev>
In-Reply-To: <264250@nixpkgs.nixlore.dev>
References: <264250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264250#issuecomment-1839904974
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was upgrading my configuration from 23.05 to 23.11 and got this error:

```
error: postgresql_11 was removed, please upgrade your postgresql version.
```

It was confusing because I have never set `services.postgresql.package = pkgs.postgresql_11`. Turns out it was implicitly set through `system.stateVersion = "20.03"`.

@ma27, I suggest changing the error message to something like this:
```
mkThrow = ver: throw ''
  Your setting of system.stateVersion = "${config.system.stateVersion}"
  implies using pkgs.postgresql_${ver}.
  However, this version was removed. Please upgrade your postgresql version by setting
  services.postgresql.package = pkgs.postgresql_13
  (or any later version).
'';
```
