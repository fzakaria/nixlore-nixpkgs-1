From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Tue, 11 Mar 2025 20:01:01 +0000
Message-ID: <387642.c2715573944@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2715573944
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mail_plugin_dir` parameter specifies from where to load Dovecot core modules, but it has no effect on changing the path from where to load additional modules.
The suggested method will not work, no additional Dovecot modules, such as the sieve plugin, will be loaded. To fix the loading, need to patch the file `src/config/config-parser.h`. In the current situation, we can't use a dynamic path.
