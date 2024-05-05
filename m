From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sun, 05 May 2024 11:16:46 +0000
Message-ID: <262124.rc1590282061@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1590264651@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1590264651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1590282061
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/darwin-sandbox.patch b/pkgs/development/web/nodejs/darwin-sandbox.patch
> @@ -0,0 +1,207 @@
> [...]
> + LINK_COMMANDS_ANDROID = """\
> + quiet_cmd_alink = AR($(TOOLSET)) $@
> +@@ -600,14 +601,14 @@ def CalculateGeneratorInputInfo(params):
> + # Use $(4) for the command, since $(2) and $(3) are used as flag by do_cmd
> + # already.
> + quiet_cmd_mac_tool = MACTOOL $(4) $<
> +-cmd_mac_tool = ./gyp-mac-tool $(4) $< "$@"
> ++cmd_mac_tool = %(python)s gyp-mac-tool $(4) $< "$@"

Yes, but then Python would be in Node.js closure for no reason.
Relevant file in the output: `lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py`.

We can remove references or replace with original shebang in postInstall, but IMO that would be a workaround while the patch fixes the problem at its core.
