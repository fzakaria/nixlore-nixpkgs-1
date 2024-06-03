From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Mon, 03 Jun 2024 07:44:34 +0000
Message-ID: <316608.c2144497603@nixpkgs.nixlore.dev>
In-Reply-To: <316608@nixpkgs.nixlore.dev>
References: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608#issuecomment-2144497603
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suspect 4494fcaab7abb0f9eb63371c243826afcc0fb9c1, because the two different directories I have now match the SHA256 of `"https://acme-v02.api.letsencrypt.org/directory ec256 <email>"` and `" ec256 <email>"`. (Note the space at the start, which is the `toString null` of the old default for the `server` option.)
