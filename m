From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-release-cli: init at 0.18.0
Date: Thu, 04 Jul 2024 18:56:10 +0000
Message-ID: <323147.c2209461107@nixpkgs.nixlore.dev>
In-Reply-To: <323147@nixpkgs.nixlore.dev>
References: <323147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323147#issuecomment-2209461107
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 323147` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gitlab-release-cli

Error log:
```console
2024/07/04 18:56:08 http: TLS handshake error from 127.0.0.1:56107: remote error: tls: bad certificate
2024/07/04 18:56:08 http: TLS handshake error from 127.0.0.1:56108: remote error: tls: bad certificate
2024/07/04 18:56:08 http: TLS handshake error from 127.0.0.1:56109: remote error: tls: bad certificate
2024/07/04 18:56:08 http: TLS handshake error from 127.0.0.1:56110: remote error: tls: bad certificate
--- FAIL: TestHTTPSCustomCA (0.07s)
    --- FAIL: TestHTTPSCustomCA/without_certificate_authority (0.05s)
        app_integration_test.go:326:
                Error Trace:    /private/tmp/nix-build-gitlab-release-cli-0.18.0.drv-0/source/internal/app/app_integration_test.go:326
                Error:          "failed to create release: failed to do request: Post \"https://127.0.0.1:56100/api/v4/projects/projectID/releases\": tls: failed to verify certificate: x5
09: “127.0.0.1” certificate is not standards compliant" does not contain "x509: certificate signed by unknown authority"
                Test:           TestHTTPSCustomCA/without_certificate_authority
    --- FAIL: TestHTTPSCustomCA/with_invalid_custom_ca_as_file_name (0.00s)
        app_integration_test.go:326:
                Error Trace:    /private/tmp/nix-build-gitlab-release-cli-0.18.0.drv-0/source/internal/app/app_integration_test.go:326
                Error:          "failed to create release: failed to do request: Post \"https://127.0.0.1:56100/api/v4/projects/projectID/releases\": tls: failed to verify certificate: x5
09: “127.0.0.1” certificate is not standards compliant" does not contain "x509: certificate signed by unknown authority"
                Test:           TestHTTPSCustomCA/with_invalid_custom_ca_as_file_name
    --- FAIL: TestHTTPSCustomCA/with_invalid_custom_ca_from_flag_as_cert_content (0.00s)
        app_integration_test.go:326:
                Error Trace:    /private/tmp/nix-build-gitlab-release-cli-0.18.0.drv-0/source/internal/app/app_integration_test.go:326
                Error:          "failed to create release: failed to do request: Post \"https://127.0.0.1:56100/api/v4/projects/projectID/releases\": tls: failed to verify certificate: x509: “127.0.0.1” certificate is not standards compliant" does not contain "x509: certificate signed by unknown authority"
                Test:           TestHTTPSCustomCA/with_invalid_custom_ca_from_flag_as_cert_content
    --- FAIL: TestHTTPSCustomCA/with_invalid_custom_ca_from_env_as_file_name (0.00s)
        app_integration_test.go:326:
                Error Trace:    /private/tmp/nix-build-gitlab-release-cli-0.18.0.drv-0/source/internal/app/app_integration_test.go:326
                Error:          "failed to create release: failed to do request: Post \"https://127.0.0.1:56100/api/v4/projects/projectID/releases\": tls: failed to verify certificate: x509: “127.0.0.1” certificate is not standards compliant" does not contain "x509: certificate signed by unknown authority"
                Test:           TestHTTPSCustomCA/with_invalid_custom_ca_from_env_as_file_name
    --- FAIL: TestHTTPSCustomCA/with_invalid_custom_ca_from_env_as_cert_content (0.00s)
        app_integration_test.go:326:
                Error Trace:    /private/tmp/nix-build-gitlab-release-cli-0.18.0.drv-0/source/internal/app/app_integration_test.go:326
                Error:          "failed to create release: failed to do request: Post \"https://127.0.0.1:56100/api/v4/projects/projectID/releases\": tls: failed to verify certificate: x509: “127.0.0.1” certificate is not standards compliant" does not contain "x509: certificate signed by unknown authority"
                Test:           TestHTTPSCustomCA/with_invalid_custom_ca_from_env_as_cert_content
```
