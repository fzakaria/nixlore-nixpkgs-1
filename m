From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etcd: build failure
Date: Mon, 17 Mar 2025 07:29:45 +0000
Message-ID: <390588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390588
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```

error: builder for '/nix/store/870m5qcmiy1dflw1cm1iaw3rn8b1ra7d-etcdserver-3.5.16.drv' failed with exit code 1;
       last 25 log lines:
       > {"level":"warn","ts":"2025-03-17T07:27:04.414429Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"warn","ts":"2025-03-17T07:27:04.414485Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"warn","ts":"2025-03-17T07:27:04.414535Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"warn","ts":"2025-03-17T07:27:04.414699Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"warn","ts":"2025-03-17T07:27:04.414940Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"warn","ts":"2025-03-17T07:27:04.415127Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"warn","ts":"2025-03-17T07:27:04.415198Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"warn","ts":"2025-03-17T07:27:04.415603Z","caller":"embed/config.go:689","msg":"Running http and grpc server on single port. This is not recommended for production."}
       > {"level":"info","ts":"2025-03-17T07:27:04.415618Z","caller":"embed/etcd.go:128","msg":"configuring peer listeners","listen-peer-urls":["unix://localhost:20527000001"]}
       > {"level":"info","ts":"2025-03-17T07:27:04.415723Z","caller":"embed/etcd.go:136","msg":"configuring client listeners","listen-client-urls":["unix://localhost:20527000000"]}
       > {"level":"info","ts":"2025-03-17T07:27:04.415834Z","caller":"embed/etcd.go:311","msg":"starting an etcd server","etcd-version":"3.5.16","git-sha":"GitNotFound","go-version":"go1.24.1","go-os":"linux","go-arch":"amd64","max-cpu-set":20,"max-cpu-available":20,"member-initialized":false,"name":"default","data-dir":"/build/TestStartEtcdWrongToken1388947204/001/token-test970655757","wal-dir":"","wal-dir-dedicated":"","member-dir":"/build/TestStartEtcdWrongToken1388947204/001/token-test970655757/member","force-new-cluster":false,"heartbeat-interval":"100ms","election-timeout":"1s","initial-election-tick-advance":true,"snapshot-count":100000,"max-wals":5,"max-snapshots":5,"snapshot-catchup-entries":5000,"initial-advertise-peer-urls":["unix://localhost:20527000001"],"listen-peer-urls":["unix://localhost:20527000001"],"advertise-client-urls":["unix://localhost:20527000000"],"listen-client-urls":["unix://localhost:20527000000"],"listen-metrics-urls":[],"cors":["*"],"host-whitelist":["*"],"initial-cluster":"default=unix://localhost:20527000001","initial-cluster-state":"new","initial-cluster-token":"etcd-cluster","quota-backend-bytes":2147483648,"max-request-bytes":1572864,"max-concurrent-streams":4294967295,"pre-vote":true,"initial-corrupt-check":false,"corrupt-check-time-interval":"0s","compact-check-time-enabled":false,"compact-check-time-interval":"1m0s","auto-compaction-mode":"","auto-compaction-retention":"0s","auto-compaction-interval":"0s","discovery-url":"","discovery-proxy":"","downgrade-check-interval":"5s"}
       > {"level":"info","ts":"2025-03-17T07:27:04.416784Z","caller":"etcdserver/backend.go:81","msg":"opened backend db","path":"/build/TestStartEtcdWrongToken1388947204/001/token-test970655757/member/snap/db","took":"600.094µs"}
       > {"level":"info","ts":"2025-03-17T07:27:04.418387Z","caller":"etcdserver/raft.go:505","msg":"starting local member","local-member-id":"213c01512465d43a","cluster-id":"1ff4d79fcae3e6a7"}
       > {"level":"info","ts":"2025-03-17T07:27:04.418417Z","logger":"raft","caller":"etcdserver/zap_raft.go:77","msg":"213c01512465d43a switched to configuration voters=()"}
       > {"level":"info","ts":"2025-03-17T07:27:04.418433Z","logger":"raft","caller":"etcdserver/zap_raft.go:77","msg":"213c01512465d43a became follower at term 0"}
       > {"level":"info","ts":"2025-03-17T07:27:04.418443Z","logger":"raft","caller":"etcdserver/zap_raft.go:77","msg":"newRaft 213c01512465d43a [peers: [], term: 0, commit: 0, applied: 0, lastindex: 0, lastterm: 0]"}
       > {"level":"info","ts":"2025-03-17T07:27:04.418451Z","logger":"raft","caller":"etcdserver/zap_raft.go:77","msg":"213c01512465d43a became follower at term 1"}
       > {"level":"info","ts":"2025-03-17T07:27:04.418468Z","logger":"raft","caller":"etcdserver/zap_raft.go:77","msg":"213c01512465d43a switched to configuration voters=(2394790549868893242)"}
       > {"level":"warn","ts":"2025-03-17T07:27:04.419945Z","caller":"auth/store.go:1253","msg":"unknown token type","type":"wrong-token","error":"auth: invalid auth options"}
       > {"level":"warn","ts":"2025-03-17T07:27:04.419964Z","caller":"etcdserver/server.go:615","msg":"failed to create token provider","error":"auth: invalid auth options"}
       > {"level":"info","ts":"2025-03-17T07:27:04.420378Z","caller":"embed/etcd.go:378","msg":"closing etcd server","name":"default","data-dir":"/build/TestStartEtcdWrongToken1388947204/001/token-test970655757","advertise-peer-urls":["unix://localhost:20527000001"],"advertise-client-urls":["unix://localhost:20527000000"]}
       > {"level":"info","ts":"2025-03-17T07:27:04.420501Z","caller":"embed/etcd.go:380","msg":"closed etcd server","name":"default","data-dir":"/build/TestStartEtcdWrongToken1388947204/001/token-test970655757","advertise-peer-urls":["unix://localhost:20527000001"],"advertise-client-urls":["unix://localhost:20527000000"]}
       > FAIL
       > FAIL  go.etcd.io/etcd/server/v3/embed 0.640s
       > FAIL
       For full logs, run 'nix log /nix/store/870m5qcmiy1dflw1cm1iaw3rn8b1ra7d-etcdserver-3.5.16.drv'.
error: 1 dependencies of derivation '/nix/store/ymly7msgvjfyjwcf7rz8gp3glqk0dnp4-etcd-3.5.16.drv' failed to build
```

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixpkgs-unstable#etcd`

### Expected behaviour

it builds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

na

### Notify maintainers

@offlinehacker 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390588
