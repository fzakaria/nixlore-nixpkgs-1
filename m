From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.setuptools-scm: roll back tomli for < 3.11 support
Date: Thu, 27 Mar 2025 09:03:20 +0000
Message-ID: <393122.c2757253487@nixpkgs.nixlore.dev>
In-Reply-To: <393122@nixpkgs.nixlore.dev>
References: <393122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393122#issuecomment-2757253487
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not:
```
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail 'tomli<=2.0.2' 'tomli'
  '';
```
This builds successfully.

For that matter, I don't understand the upstream bug report that lead to this "fix": https://github.com/pypa/setuptools-scm/issues/1090
The stacktrace includes `pip` and `toml`, I don't see how it relates to setuptools-scm or tomli.
