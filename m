From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 21:56:12 +0000
Message-ID: <267936.c1815377386@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#issuecomment-1815377386
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      What's the motivation for replacing the initial script with socket auth?

@markuskowa The `initialScript` is extra complexity in the test. The need to set up the `StoragePass` is extra complexity at the user site. When we run slurmdbd and mysqld on the same node (reasonable default), we can run slurmdbd under the "slurm"* user and then there's no need for any additional authentication. No need for `StoragePass=`

* Maybe we make a separate user, so that slurmd and slurmctld do not get direct access to the database
