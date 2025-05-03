From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmctl: 1.14.7 -> 2.2.0
Date: Sat, 03 May 2025 22:07:01 +0000
Message-ID: <403384.rc2072474262@nixpkgs.nixlore.dev>
In-Reply-To: <403384.patch.b7a480e827b4@nixpkgs.nixlore.dev>
References: <403384@nixpkgs.nixlore.dev> <403384.patch.b7a480e827b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403384#discussion_r2072474262
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
> @@ -35,36 +31,25 @@ buildGoModule rec {
>      installShellFiles
>    ];
>  
> -  # Trusted by this computer: no: x509: “cert-manager” certificate is not trusted
> -  doCheck = !stdenv.hostPlatform.isDarwin;

This still applies when building with the sandbox enabled

```
--- FAIL: Test_describeDebugging (0.02s)
    --- FAIL: Test_describeDebugging/Debug_test_cert_without_trusting_CA (0.02s)
        secret_test.go:212: describeDebugging() = "Debugging:\n\tTrusted by this computer:\tno: x509: “test@cert-manager.io” certificate is not trusted\n\tCRL Status:\tNo CRL endpoints set\n\tOCSP Status:\tCannot check OCSP, does not have a CA or intermediate certificate provided", want one of "Debugging:\n\tTrusted by this computer:\tno: x509: certificate signed by unknown authority\n\tCRL Status:\tNo CRL endpoints set\n\tOCSP Status:\tCannot check OCSP, does not have a CA or intermediate certificate provided", "Debugging:\n\tTrusted by this computer:\tno: x509: “cert-manager” certificate is not trusted\n\tCRL Status:\tNo CRL endpoints set\n\tOCSP Status:\tCannot check OCSP, does not have a CA or intermediate certificate provided"
--- FAIL: Test_describeTrusted (0.00s)
    --- FAIL: Test_describeTrusted/Describe_test_certificate (0.00s)
        secret_test.go:340: describeTrusted() = "no: x509: “test@cert-manager.io” certificate is not trusted", want one of "no: x509: certificate signed by unknown authority", "no: x509: “cert-manager” certificate is not trusted"
FAIL
FAIL    github.com/cert-manager/cmctl/v2/pkg/inspect/secret     3.331s
```
