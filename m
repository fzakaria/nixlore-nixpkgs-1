From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not sign with package `qdigidoc` and eID card
Date: Mon, 18 Nov 2024 12:25:50 +0000
Message-ID: <334397.c2482898075@nixpkgs.nixlore.dev>
In-Reply-To: <334397@nixpkgs.nixlore.dev>
References: <334397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334397#issuecomment-2482898075
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hellwolf : It works! Thank you a lot!
Your solution with screenshot:

1. Download certificate:

        $ openssl s_client -showcerts -connect eid-dd.ria.ee:443 </dev/null 2>/dev/null|openssl x509 -outform PEM > eid-ts.pem

2. Goto:

        Settings of qdigidoc4 ->
        signing services ->
        (Access to Time-Stamping service)
        use manually configured access ->
        [ADD CERTIFICATE] ->
        select the certificate you obtained via step (1).

![Screenshot_2024-11-18_14-19-17](https://github.com/user-attachments/assets/4d17e891-0cb7-43b3-8859-ebf360c6cb8b)

@flokli Does the certificate (step 1)  live in your package? Could you add it?
