From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Tue, 30 Apr 2024 01:17:42 +0000
Message-ID: <307838.c2084057887@nixpkgs.nixlore.dev>
In-Reply-To: <307838@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#issuecomment-2084057887
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `doCheck` and `dontCheck` are both supported and `dontCheck` is a "negating alias" of `doCheck`, should `doCheck` take precedence over `dontCheck` if both are present in a derivation?

The most typical variant is `dontPhase`. So, we should have something like

- `dontCheck` to control if checkPhase will be executed 
  - default `true`, since checks are not enabled by default
- if `doCheck` is set either as `true` or `false`, emit a warning and set `dontCheck  = (!doCheck)`

The same for all the other `doPhase` variables.
