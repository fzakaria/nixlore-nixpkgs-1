From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: skip tests that require network, enable __darwinAllowLocalNetworking
Date: Thu, 03 Apr 2025 17:12:08 +0000
Message-ID: <394921.c2776447862@nixpkgs.nixlore.dev>
In-Reply-To: <394921@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921#issuecomment-2776447862
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2025/04/03 16:44:18 http: TLS handshake error from 127.0.0.1:51660: remote error: tls: bad certificate
2025/04/03 16:44:18 http: TLS handshake error from 127.0.0.1:51661: remote error: tls: bad certificate
2025/04/03 16:44:18 http: TLS handshake error from 127.0.0.1:51662: remote error: tls: bad certificate
2025/04/03 16:44:18 http: TLS handshake error from 127.0.0.1:51663: remote error: tls: bad certificate
--- FAIL: TestHTTPSClient (0.07s)
    --- FAIL: TestHTTPSClient/Negative_Test:_No_Root_Ca (0.00s)
        --- FAIL: TestHTTPSClient/Negative_Test:_No_Root_Ca/http.send (0.00s)
            http_test.go:2658: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:51647", "tls_client_cert_file": "testdata/client-cert.pem", "tls_client_key_file": "testdata/client-key.pem"}, x): eval_builtin_error: http.send: Get "https://127.0.0.1:51647": tls: failed to verify certificate: x509: OSStatus -26276'
    --- FAIL: TestHTTPSClient/Negative_Test:_System_Certs_do_not_include_local_rootCA (0.00s)
        --- FAIL: TestHTTPSClient/Negative_Test:_System_Certs_do_not_include_local_rootCA/http.send (0.00s)
            http_test.go:2678: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:51647", "tls_client_cert_file": "testdata/client-cert.pem", "tls_client_key_file": "testdata/client-key.pem", "tls_use_system_certs": true}, x): eval_builtin_error: http.send: Get "https://127.0.0.1:51647": tls: failed to verify certificate: x509: OSStatus -26276'
2025/04/03 16:44:18 http: TLS handshake error from 127.0.0.1:51675: remote error: tls: bad certificate
--- FAIL: TestHTTPSNoClientCerts (0.02s)
    --- FAIL: TestHTTPSNoClientCerts/Negative_Test:_System_Certs_do_not_include_local_rootCA (0.00s)
        --- FAIL: TestHTTPSNoClientCerts/Negative_Test:_System_Certs_do_not_include_local_rootCA/http.send (0.00s)
            http_test.go:2917: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:51664", "tls_use_system_certs": true}, x): eval_builtin_error: http.send: Get "https://127.0.0.1:51664": tls: failed to verify certificate: x509: OSStatus -26276'
FAIL
FAIL    github.com/open-policy-agent/opa/v1/topdown     2.845s
FAIL
~
```
