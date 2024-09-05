From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 18:38:31 +0000
Message-ID: <331150.c2332402001@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332402001
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @corngood @GGG-KILLER would it be an acceptable (temporary?) solution to add an argument to buildDotnetModule that allows toggling the `--no-build` flag?

~Yes, I believe it would be a good solution, another option that wouldn't require changing `buildDotnetModule` would be to set `dontPublish = true;` and then run the `dotnet publish` yourself, I don't know which would be preferable here, maybe @corngood can weight in on this.~

EDIT: Nevermind, `dontPublish` is part of #336824 which is still WIP. I guess the only option is to modify `buildDotnetModule`'s publish step to not pass `--no-build` if a flag is set then.

> I assume it is there to avoid redundant work as we've already done a build using `dotnet build` in an earlier phase?

Yeah, ideally it is to ensure the build was ran and that the publish won't re-do any of the work, technically it wouldn't be needed if we had another way to guarantee that the build step has been ran before the publish step already.
