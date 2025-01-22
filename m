From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Wed, 22 Jan 2025 12:26:04 +0000
Message-ID: <351516.c2607115375@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2607115375
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have exactly the bug as posted above: with capSysNice = false; in my nixos config, things launch fine but I get slowdown after ~30 minutes. With capSysNice = true; I get `failed to inherit capabilities: Operation not permitted`, which almost definitely _is_ related to CAP_SYS_NICE just based on the error.

My understanding is that this is because gamescope running from inside steam is running in an FHSEnv, and capabilities aren't allowed to be granted in there due to how it works. My question was whether it would be possible to just give the whole FHSEnv CAP_SYS_NICE as it is created? I'm not sure if that's possible though.
