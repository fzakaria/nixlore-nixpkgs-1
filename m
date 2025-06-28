From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Sat, 28 Jun 2025 17:17:02 +0000
Message-ID: <384582.c3015820605@nixpkgs.nixlore.dev>
In-Reply-To: <384582@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#issuecomment-3015820605
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `mailer.ENABLED` parameter was added, this example needs to be changed:
```
        example = literalExpression ''
          {
...
            mailer = {
              ENABLED = true;
              PROTOCOL = "smtp+starttls";
              SMTP_ADDR = "smtp.example.org";
              SMTP_PORT = "587";
              FROM = "Gitea Service <do-not-reply@example.org>";
              USER = "do-not-reply@example.org";
            };
...
```
