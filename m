From: "RichardFevrier" <RichardFevrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cloudflared: move igress type from attrset to list of attrsets
Date: Fri, 18 Sep 2026 13:24:51 +0000
Message-ID: <417377.c5730640780@nixpkgs.nixlore.dev>
In-Reply-To: <417377@nixpkgs.nixlore.dev>
References: <417377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417377#issuecomment-5730640780
X-GitHub-Login: RichardFevrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if your implementation respects order @arunoruto ?
Because with the actual implem if you do:
```
ingress = {
  "ssh.${domain}" = "ssh://localhost:22";
  "*.${domain}" = "http://localhost:80";
};
```
In the actual systemd service you get reverse config order and so you cant ssh on the machine...
