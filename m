From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `switch-to-configuration` starts unmodified units
Date: Sat, 09 Mar 2024 15:59:35 +0000
Message-ID: <294312.c1986897254@nixpkgs.nixlore.dev>
In-Reply-To: <294312@nixpkgs.nixlore.dev>
References: <294312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294312#issuecomment-1986897254
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is directly related to #228528

Oh yeah given that they also suspect `systemctl daemon-reload` to be part of the problem, both issues had probably the same root cause.

Originally I went from a different starting point (`Type=simple` most notably and in one case even w/o any timer) to investigate it and given the different base situation I also failed to find another issue being related to that :sweat_smile:

cc @winterqt I think you were right with your suspicion of `systemctl daemon-reload` as described above.

What I'm wondering is, is this the expected behavior of `systemctl daemon-reload`? I mean, it's certainly supposed to refresh its state, but not entirely sure if it's supposed to forget about units that were started up correctly. Running `systemctl start multi-user.target` (as opposed to `systemctl restart multi-user.target`) doesn't seem to start up these units. So maybe we can defer the entire issue to systemd?
