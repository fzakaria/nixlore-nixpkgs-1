From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turso-cli: 0.85.3 -> 0.86.3
Date: Wed, 18 Oct 2023 14:24:54 +0000
Message-ID: <261729.c1768580780@nixpkgs.nixlore.dev>
In-Reply-To: <261729@nixpkgs.nixlore.dev>
References: <261729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261729#issuecomment-1768580780
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why the auth it wasn't working before, it uses the embedded version on the request to the server, but `echo "v${version}" > internal/cmd/version.txt` adds a newline at the end of the file. So the embedded version was `"v0.85.3\n"`.

Turso uses `printf` for that, which doesn't add a newline:
https://github.com/tursodatabase/turso-cli/blob/main/internal/cmd/version_prod.go#L11
