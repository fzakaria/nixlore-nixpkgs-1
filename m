From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82Extensions.blackfire: block php zts builds
Date: Tue, 12 Dec 2023 04:23:48 +0000
Message-ID: <273516.r1776564448@nixpkgs.nixlore.dev>
In-Reply-To: <273516@nixpkgs.nixlore.dev>
References: <273516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273516#pullrequestreview-1776564448
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it the right place for the assert ?

Shouldn't it be just after the function parameters?

I have the feeling that this is not the most appropriate place for it.

I would do the following:

```nix
, common-updater-scripts
}:

assert lib.assertMsg (!php.ztsSupport) "blackfire only supports non zts versions of PHP";

let
  phpMajor = lib.versions.majorMinor php.version;
```

WDYT?
