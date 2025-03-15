From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker swarm stacks sometimes stuck on boot, docker may start too early (suspecting systemd service's after property)
Date: Sat, 15 Mar 2025 19:36:44 +0000
Message-ID: <323841.c2726957010@nixpkgs.nixlore.dev>
In-Reply-To: <323841@nixpkgs.nixlore.dev>
References: <323841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323841#issuecomment-2726957010
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this bug back and it finally turns out to seem not related with cloud-init, but rather a combination of restarting docker (with swarm enabled) and rebooting right after it. It happens more often on some hosts than others, it can probably be reproduced with `systemctl restart docker.service; sleep 2; reboot` (the bug doesn't occur everytime).
