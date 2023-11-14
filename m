From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib test driver: wait_for_unit: error handling, obscure KeyError: 'ActiveState'
Date: Tue, 14 Nov 2023 03:34:28 +0000
Message-ID: <266690.c1809491629@nixpkgs.nixlore.dev>
In-Reply-To: <266690@nixpkgs.nixlore.dev>
References: <266690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266690#issuecomment-1809491629
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly a better reproducer: try `wait_for_unit("multi-user.target")` (or any `.target`). When I run `systemctl show multi-user.target` locally/outsdie the VM I observe `ActiveState=active`. It fails pretty consistently inside the VM for me
