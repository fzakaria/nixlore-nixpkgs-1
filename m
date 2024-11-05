From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Tue, 05 Nov 2024 05:07:48 +0000
Message-ID: <353709.c2456246094@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2456246094
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth thanks for chiming in. This is a _non_  darwin issue. As it is only present when the code is executed on an non `APPLE` system. 
I can build `pgadmin` just fine on `2.24.9` on `aarch64-darwin`. My "patch" above just disables the `chroot` condition for all systems 

Also, even worse, when trying to build `pgadmin` on linux: Due to being unkillable, the system will not reboot nor shutdown! It will hang forever on a watchdog issue and the system needs to be powered down by hand. This can be a huge issue for bare-metal servers
