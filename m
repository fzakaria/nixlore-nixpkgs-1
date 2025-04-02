From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: skip tests that require network, enable __darwinAllowLocalNetworking
Date: Wed, 02 Apr 2025 14:23:09 +0000
Message-ID: <394921.c2772730905@nixpkgs.nixlore.dev>
In-Reply-To: <394921@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921#issuecomment-2772730905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing on darwin with:
```
2025/04/02 14:17:01 http: TLS handshake error from 127.0.0.1:54189: remote error: tls: bad certificate
2025/04/02 14:17:01 http: TLS handshake error from 127.0.0.1:54190: remote error: tls: bad certificate
2025/04/02 14:17:01 http: TLS handshake error from 127.0.0.1:54191: remote error: tls: bad certificate
2025/04/02 14:17:01 http: TLS handshake error from 127.0.0.1:54192: remote error: tls: bad certificate
--- FAIL: TestHTTPSClient (0.05s)
    --- FAIL: TestHTTPSClient/Negative_Test:_No_Root_Ca (0.00s)
        --- FAIL: TestHTTPSClient/Negative_Test:_No_Root_Ca/http.send (0.00s)
            http_test.go:2658: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:54176", "tls_clien>
    --- FAIL: TestHTTPSClient/Negative_Test:_System_Certs_do_not_include_local_rootCA (0.00s)
        --- FAIL: TestHTTPSClient/Negative_Test:_System_Certs_do_not_include_local_rootCA/http.send (0.00s)
            http_test.go:2678: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:54176", "tls_clien>
2025/04/02 14:17:01 http: TLS handshake error from 127.0.0.1:54204: remote error: tls: bad certificate
--- FAIL: TestHTTPSNoClientCerts (0.02s)
    --- FAIL: TestHTTPSNoClientCerts/Negative_Test:_System_Certs_do_not_include_local_rootCA (0.00s)
        --- FAIL: TestHTTPSNoClientCerts/Negative_Test:_System_Certs_do_not_include_local_rootCA/http.send (0.00s)
            http_test.go:2917: Expected error '“my-server” certificate is not standards compliant' but got: 'http.send({"method": "get", "url": "https://127.0.0.1:54193", "tls_use_s>
FAIL
FAIL    github.com/open-policy-agent/opa/v1/topdown     2.596s
FAIL
```
