From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: make version and source overridable
Date: Mon, 10 Mar 2025 15:56:48 +0000
Message-ID: <388715.c2711071147@nixpkgs.nixlore.dev>
In-Reply-To: <388715@nixpkgs.nixlore.dev>
References: <388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388715#issuecomment-2711071147
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those packages have this pattern because they are a generic builder and are called multiple times from nixpkgs.
E.g. for ffmpeg: `ffmpeg_6`, `ffmpeg_7`, `ffmpeg_7-headless` `ffmpeg_7-full` are all constructed by calling the `generic.nix` file with different args.

I am not 100% against having it in the `.override` interface, so if you wish to keep it, then keep it.
