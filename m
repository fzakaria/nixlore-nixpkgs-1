From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: skip tests that require network, enable __darwinAllowLocalNetworking
Date: Mon, 31 Mar 2025 14:52:50 +0000
Message-ID: <394921.c2766494678@nixpkgs.nixlore.dev>
In-Reply-To: <394921@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921#issuecomment-2766494678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it is not enough:
```
2025/03/31 14:34:09 http: TLS handshake error from 127.0.0.1:51348: remote error: tls: bad certificate
2025/03/31 14:34:09 http: TLS handshake error from 127.0.0.1:51349: remote error: tls: bad certificate
2025/03/31 14:34:09 http: TLS handshake error from 127.0.0.1:51350: remote error: tls: bad certificate
2025/03/31 14:34:09 http: TLS handshake error from 127.0.0.1:51351: remote error: tls: bad certificate
--- FAIL: TestHTTPSClient (0.06s)
    --- FAIL: TestHTTPSClient/Negative_Test:_No_Root_Ca (0.00s)
        --- FAIL: TestHTTPSClient/Negative_Test:_No_Root_Ca/http.send (0.00s)
            http_test.go:2658: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:51335", "tls_client_cert_file": "testdata/client-cert.pem", "tls_client_key_file": "testdata/client-key.pem"}, x): eval_builtin_error: http.send: Get "https://127.0.0.1:51335": tls: failed to verify certificate: x509: OSStatus -26276'
    --- FAIL: TestHTTPSClient/Negative_Test:_System_Certs_do_not_include_local_rootCA (0.00s)
        --- FAIL: TestHTTPSClient/Negative_Test:_System_Certs_do_not_include_local_rootCA/http.send (0.00s)
            http_test.go:2678: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:51335", "tls_client_cert_file": "testdata/client-cert.pem", "tls_client_key_file": "testdata/client-key.pem", "tls_use_system_certs": true}, x): eval_builtin_error: http.send: Get "https://127.0.0.1:51335": tls: failed to verify certificate: x509: OSStatus -26276'
2025/03/31 14:34:09 http: TLS handshake error from 127.0.0.1:51363: remote error: tls: bad certificate
--- FAIL: TestHTTPSNoClientCerts (0.02s)
    --- FAIL: TestHTTPSNoClientCerts/Negative_Test:_System_Certs_do_not_include_local_rootCA (0.00s)
        --- FAIL: TestHTTPSNoClientCerts/Negative_Test:_System_Certs_do_not_include_local_rootCA/http.send (0.00s)
            http_test.go:2917: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:51352", "tls_use_system_certs": true}, x): eval_builtin_error: http.send: Get "https://127.0.0.1:51352": tls: failed to verify certificate: x509: OSStatus -26276'
FAIL
FAIL    github.com/open-policy-agent/opa/v1/topdown     1.779s
FAIL
```
