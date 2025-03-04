From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Tue, 04 Mar 2025 16:09:36 +0000
Message-ID: <370003.c2698185755@nixpkgs.nixlore.dev>
In-Reply-To: <370003@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003#issuecomment-2698185755
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  systemctl start doesn't throw an error but the service enters a failed state afterwards. I wonder if there's a different unit configuration that could be used to make systemd recognise the failure?


Yes you need `Type=notify`  and have the service send `sd_notify_ready()` on successful startup. idk if osquery supports the notify protocol though
