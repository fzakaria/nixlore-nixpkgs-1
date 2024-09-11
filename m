From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Wed, 11 Sep 2024 15:09:40 +0000
Message-ID: <322400.c2343950255@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2343950255
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a possibility of a race condition on computer boot for setting up the cdi configuration? Everytime the computer restarts the docker daemon is unable to start those with `driver: cdi`. sytemctl logs:

`msg="failed to start container" container=c20614b2a2f6965fa6364584df66d6094b6a44aef0b406a96c0b794db280510d error="could not select device driver \"cdi\" with capabilities: [[]]"`

running `docker compose up` after boot does work though.
