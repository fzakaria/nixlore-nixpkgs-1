From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Fri, 23 May 2025 13:34:52 +0000
Message-ID: <409848.c2904447947@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2904447947
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of the PR is that even if you point your `NIX_SSL_CERT_FILE` at your actual ca-bundle.crt, you wont be able to read the path directly from your build sandbox.
This is an issue still in discussion, until then, this workaround will just detect and unreadable NIX_SSL_CERT_FILE and just replace it with a default certificate.
