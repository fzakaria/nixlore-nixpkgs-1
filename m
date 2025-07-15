From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module improvement: gitlab-runner settings for individual runners
Date: Tue, 15 Jul 2025 20:40:41 +0000
Message-ID: <326256.c3075539769@nixpkgs.nixlore.dev>
In-Reply-To: <326256@nixpkgs.nixlore.dev>
References: <326256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326256#issuecomment-3075539769
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue when trying to set `output_limit` for a single runner, and it turns out I could use `services.gitlab-runner.services.<name>.registrationFlags = [ "--output-limit 65535" ];`. All these flags are passed to the `gitlab-runner register` command, so it should be possible to set most things in this way?
