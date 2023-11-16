From: "joser93" <joser93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker socket location in /run/user?
Date: Thu, 16 Nov 2023 17:15:34 +0000
Message-ID: <265419.c1814886990@nixpkgs.nixlore.dev>
In-Reply-To: <265419@nixpkgs.nixlore.dev>
References: <265419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265419#issuecomment-1814886990
X-GitHub-Login: joser93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking this line https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/docker-rootless.nix#L66 makes me think, with adding a conditional that checks if user is root, sets DOCKER_HOST with /var/run/docker.sock, will solve this?

Because, with rootless config, the docker.sock for root still available and still can be used, because as a workaround I create a symbolic link to /run/user/0/docker.sock to fix it.
