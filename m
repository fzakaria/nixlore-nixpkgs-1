From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Wed, 27 Nov 2024 15:08:00 +0000
Message-ID: <359214.c2504114750@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-2504114750
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://superuser.com/questions/82123/mac-whats-cfusertextencoding-for it's a environment variable that gets injected into processes by mac if a file `~/.CFUserTextEncoding` exists. The envvar has the format `<userid in hex>:0:0;` hence the 0x15F = 351. I'm surprised we haven't run into this anywhere else...
