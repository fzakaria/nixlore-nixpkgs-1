From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 30 Oct 2025 19:22:10 +0000
Message-ID: <388463.c3469706286@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3469706286
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a newline seems to be missing somewhere before extraConfig

thanks, should be fixed
```diff
<         (concatMapAttrsStringSep "\n" (key: value: "  ${key} = ${value}") cfg.pluginSettings)
---
>         (concatMapAttrsStringSep "\n" (key: value: ''
>           ${key} = ${value}
>         '') cfg.pluginSettings)
```
and thanks for the CVE notice, I'll update the package to 2.4.2 & fix the merge conflict while I'm at it

edit: building with `pcre2` (new dependency according to release notes, see https://github.com/dovecot/core/commit/49ae6e798310e5c4b96709db435a3714ea6468a8) under `buildInputs` throws
```
make[3]: *** No rule to make target '-L/nix/store/wqlkv0cjacnm7arca156p3d3vh0kdbmk-pcre2-10.46/lib', needed by 'test-regex'.  Stop.
```
without `pcre2` it builds fine (tests also succeeded) - will look into this later, no clue if it actually needs to be added to `buildInputs`
