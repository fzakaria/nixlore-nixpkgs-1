From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kicad's Python: "import ssl" -> libcrypto.so.3: version `OPENSSL_3.3.0' not found
Date: Wed, 30 Jul 2025 07:47:33 +0000
Message-ID: <357336.c3135214672@nixpkgs.nixlore.dev>
In-Reply-To: <357336@nixpkgs.nixlore.dev>
References: <357336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357336#issuecomment-3135214672
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing the same issue on the project-chip/matter project
Noticed that 
```bash
python -c 'import ssl; print(ssl.OPENSSL_VERSION)'
```

Gives `OpenSSL 3.4.1 11 Feb 2025`

So I assume that I need to make sure it's actually not just hardcode the 3.3.0 somewhere in code and that it's a little less strict about that verification.
