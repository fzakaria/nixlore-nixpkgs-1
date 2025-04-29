From: "inv3rse" <inv3rse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Tue, 29 Apr 2025 18:46:16 +0000
Message-ID: <383499.c2839887960@nixpkgs.nixlore.dev>
In-Reply-To: <383499@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#issuecomment-2839887960
X-GitHub-Login: inv3rse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pta2002 I might be mistaken, but it looks like the cert file is not loaded correctly as the string interpolation is missing in
```nix
LoadCredential = [
  "credentials.json:${tunnel.credentialsFile}"
] ++ (lib.optional (certFile != null) "cert.pem:certFile");
```
