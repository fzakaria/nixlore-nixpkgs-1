From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardware/nvidia-container-toolkit: mount `nvidia-driver/share`
Date: Mon, 27 May 2024 21:04:31 +0000
Message-ID: <314840.c2134045847@nixpkgs.nixlore.dev>
In-Reply-To: <314840@nixpkgs.nixlore.dev>
References: <314840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314840#issuecomment-2134045847
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't find a way to use exportReferencesGraph successfully here; I am not familiar with it, let me know if you think I should adapt this PR to use exportReferencesGraph instead, although I might need a tip on how to use it.

IMO treating symptoms is OK, especially given our limited time. We can work on the proper/general fix as the next step. The way I'd approach this is I'd replace the bash+jq+template rendering with a single python script, that can parse both the `nvidia-ctk`-generated CDI config, and the `exportReferencesGraph` json, and then complete the CDI config's "mounts"
