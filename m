From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignition: init at 1.1.3
Date: Wed, 26 Mar 2025 12:10:37 +0000
Message-ID: <385228.c2754192985@nixpkgs.nixlore.dev>
In-Reply-To: <385228@nixpkgs.nixlore.dev>
References: <385228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385228#issuecomment-2754192985
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error you are seeing is related to https://github.com/NixOS/nixpkgs/issues/318830. You can add the following as a workaround:

```
  preFixup = ''
    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'io.github.flattool.Ignition';" $out/bin/io.github.flattool.Ignition
  '';
```
