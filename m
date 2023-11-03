From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix flask compatibility
Date: Fri, 03 Nov 2023 10:39:20 +0000
Message-ID: <264650.rc1381470033@nixpkgs.nixlore.dev>
In-Reply-To: <264650.rc1380924226@nixpkgs.nixlore.dev>
References: <264650@nixpkgs.nixlore.dev> <264650.rc1380924226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264650#discussion_r1381470033
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -16,6 +17,30 @@ let
>      self = py;
>      packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) (
>        [
> +        (
> +          # Due to flask > 2.3 the login will not work

`octoprint` pins their version of `flask` and `werkzeug`, therefore there is no upstream issue. I still created an heads-up issue upstream so the developers can be aware of the upcoming issue..
