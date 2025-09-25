From: "noahzuch" <noahzuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Thu, 25 Sep 2025 14:26:48 +0000
Message-ID: <309623.c3334442220@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-3334442220
X-GitHub-Login: noahzuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround would be to use:
```
security.pki.certificates = [
    (builtins.readFile <ca_file_path>)
  ];
```
This reads the ca file directly into the configuration file and it does not have to be loaded when merging the certs.
