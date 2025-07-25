From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Fri, 25 Jul 2025 08:41:41 +0000
Message-ID: <423747.c3116924710@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747#issuecomment-3116924710
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423747`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16517547613

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `x86_64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/internal/leb128	0.349s
ok  	github.com/open-policy-agent/opa/internal/logging	0.406s
ok  	github.com/open-policy-agent/opa/internal/merge	0.435s
ok  	github.com/open-policy-agent/opa/internal/pathwatcher	0.478s
ok  	github.com/open-policy-agent/opa/internal/planner	0.572s
ok  	github.com/open-policy-agent/opa/internal/presentation	1.108s
ok  	github.com/open-policy-agent/opa/internal/prometheus	0.552s
time="2025-07-25T08:41:15Z" level=debug msg="Signing ECR authorization token request"
--- FAIL: TestECR (0.02s)
    ecr_test.go:43: ecrServer.getAuthorizationToken = ecr get authorization token HTTP request failed: Post "http://127.0.0.1:49312": dial tcp 127.0.0.1:49312: connect: operation not permitted
    ecr_test.go:47: token.AuthorizationToken = "", want = "secret"
    ecr_test.go:53: token.ExpiresAt = 0001-01-01 00:00:00 +0000 UTC, want = 2023-02-13 03:28:38.209 +0000 UTC
time="2025-07-25T08:41:15Z" level=debug msg="Received response from kms sign digest service." headers="map[Content-Length:[79] Content-Type:[text/plain; charset=utf-8] Date:[Fri, 25 Jul 2025 08:41:15 GMT]]" status="200 OK" url="http://127.0.0.1:49313"
time="2025-07-25T08:41:15Z" level=debug msg="Received response from kms sign digest service." headers="map[Content-Length:[13] Content-Type:[text/plain; charset=utf-8] Date:[Fri, 25 Jul 2025 08:41:15 GMT]]" status="500 Internal Server Error" url="http://127.0.0.1:49315"
time="2025-07-25T08:41:15Z" level=debug msg="Error response with response body: Backend error"
time="2025-07-25T08:41:15Z" level=debug msg="Received response from kms sign digest service." headers="map[Content-Length:[38] Content-Type:[text/plain; charset=utf-8] Date:[Fri, 25 Jul 2025 08:41:15 GMT]]" status="400 Bad Request" url="http://127.0.0.1:49317"
time="2025-07-25T08:41:15Z" level=debug msg="Error response with response body: { \"__type\" :\"SerializationException\" }"
FAIL
FAIL	github.com/open-policy-agent/opa/internal/providers/aws	0.619s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `aarch64-darwin`

open-policy-agent
<pre>{"decision_id":"f0c736c3-01c1-4167-97b5-710faf687dc8","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":13000,"timer_rego_query_eval_ns":1458,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.658997Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"8a259873-fbda-41eb-880c-b8810acfb517","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":13208,"timer_rego_query_eval_ns":1458,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.659316Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"a37e0ac8-46c8-4dce-9e8d-3da8284b60f8","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":22083,"timer_rego_query_eval_ns":3000,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.659763Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"c8f4fe15-0d76-42c9-96eb-bbba8213d99a","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":16958,"timer_rego_query_eval_ns":1916,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.660108Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"b2c6c6f1-d225-4a03-a2fb-98baa65e1ec7","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":15208,"timer_rego_query_eval_ns":1792,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.660439Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"2447d1e9-700d-403a-a8ec-022f3b68ce9b","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":16500,"timer_rego_query_eval_ns":2250,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.660831Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"b6769d1d-4eee-4281-a2b7-bd47845924f8","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":13916,"timer_rego_query_eval_ns":1750,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.661177Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"650ea821-96ad-4afb-bfa6-3dd2108c1557","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":13583,"timer_rego_query_eval_ns":1708,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.661666Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"bfe9110a-0931-4954-b618-bc8e4b30d394","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":14083,"timer_rego_query_eval_ns":1542,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.662105Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"9699ca6e-6710-4ba7-a751-65c6696795a4","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":14625,"timer_rego_query_eval_ns":1584,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.662431Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"6c299bf8-d12e-4113-88c9-19f876231d03","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":13833,"timer_rego_query_eval_ns":1750,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.662961Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"b742fadb-2240-4074-824a-aed58d81b17f","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":12583,"timer_rego_query_eval_ns":1542,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.663454Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"128a2d21-855e-4c14-953d-5eaa63827219","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":16000,"timer_rego_query_eval_ns":1708,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.663825Z","type":"openpolicyagent.org/decision_logs"}
{"decision_id":"10c183ad-99c8-47a0-b745-fa690ee4288f","input":{},"labels":{"id":"5ffff601-8152-4f43-9d77-013c6a09f358","version":"1.6.0"},"level":"info","metrics":{"timer_rego_query_compile_ns":22208,"timer_rego_query_eval_ns":2542,"timer_server_handler_ns":0},"msg":"Decision Log","query":"plus(1, 1)","result":[{}],"time":"2025-07-25T08:36:02Z","timestamp":"2025-07-25T08:36:02.664321Z","type":"openpolicyagent.org/decision_logs"}
--- FAIL: TestBenchMainWithBundleRegoVersion (0.00s)
    --- FAIL: TestBenchMainWithBundleRegoVersion/bundle_tar,_v0_bundle,_e2e (4.32s)
        bench_test.go:1263: Unexpected return code 1, expected 0
FAIL
FAIL	github.com/open-policy-agent/opa/cmd	237.130s
FAIL</pre>
