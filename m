From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscrypt-wrapper: remove package and NixOS modules
Date: Sun, 15 Sep 2024 08:32:58 +0000
Message-ID: <341838.c2351464401@nixpkgs.nixlore.dev>
In-Reply-To: <341838@nixpkgs.nixlore.dev>
References: <341838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341838#issuecomment-2351464401
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this

```nix
services.dnsdist =
 { enable = true;
   dnscrypt.enable = true;
   dnscrypt.providerKey = "/path/to/secret.key";
   extraConfig = ''
     # DNS resolver to wrap
     newServer({address="127.0.0.1:53", name="local-bind"})
   '';
 };
```

should be equivalent to

```nix
services.dnscrypt-wrapper =
  { enable = true;
    address = "[::]";
    port = 443;
    providerKey.public = "/path/to/public.key";
    providerKey.secret = "/path/to/secret.key";
  };
```

(except that now the key rotation will be performed much faster, so
dnscrypt-proxy won't complain about insecure defaults)
