From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Fri, 18 Oct 2024 01:59:02 +0000
Message-ID: <309623.c2421076561@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-2421076561
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> getting the same error

Try:

```
  security.pki = {
    certificateFiles = [
	  ./rootCA.crt
    ];
  };
```

The CA is built in a container, and thus absolute path won't be available inside, but store path can.
