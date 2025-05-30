From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Fri, 30 May 2025 13:49:55 +0000
Message-ID: <390485.rc2115969142@nixpkgs.nixlore.dev>
In-Reply-To: <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2115969142
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  abseil-cpp,

```suggestion
```
opentelemetry-1.21.0 has been [released](https://github.com/open-telemetry/opentelemetry-cpp/releases/tag/v1.21.0). Please update.

External abseil-cpp shall be removed, as per the changelog:

> * The build option WITH_ABSEIL is no longer used, and opentelemetry-cpp
will no longer use any release of abseil provided externally,
for its own use.
> * Instead, opentelemetry-cpp will only use an internal abseil version.
> * This change resolves long standing binary integrity issues,
that occurred in the past when mixing several versions of abseil
in the build.
