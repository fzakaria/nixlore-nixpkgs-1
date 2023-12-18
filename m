From: "sergeykranga" <sergeykranga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Mon, 18 Dec 2023 13:12:51 +0000
Message-ID: <268986.c1860465966@nixpkgs.nixlore.dev>
In-Reply-To: <268986@nixpkgs.nixlore.dev>
References: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986#issuecomment-1860465966
X-GitHub-Login: sergeykranga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is still an issue with 23.11. what is even weirder is that i launch 5 instances, and one of them works just fine.

also found that it doesn't work with gp2 volumes too, which might be an indicator of something else. still looking.

update: sometimes gp2 works.. :exploding_head: 

update 2: noticed that when it doesn't work, the non-lo network interface is not set up (only lo shows up in ifconfig), i think that's the issue. still looking.

update 4: restarting `dhcpcd.service` fixes the instance check and the instance becomes healthy. digging into dhcpd
