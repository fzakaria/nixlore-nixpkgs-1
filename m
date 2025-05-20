From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.17.3 -> 3.18.2
Date: Tue, 20 May 2025 15:07:44 +0000
Message-ID: <408841.c2894779794@nixpkgs.nixlore.dev>
In-Reply-To: <408841@nixpkgs.nixlore.dev>
References: <408841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408841#issuecomment-2894779794
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @cameronraysmith as this bump causes a test to fail in the holos package.

```
       >             # Render the platform to render the prometheus chart. (2.198s)
       >             > exec holos render platform
       >             [stderr]
       >             rendered prometheus in 2.094191625s
       >             rendered platform in 2.094294167s
       >             > stderr -count=1 '^rendered prometheus'
       >             > stderr -count=1 '^rendered platform'
       >             > cmp deploy/components/prometheus/prometheus.gen.yaml want/1.prometheus.gen.yaml
       >             diff deploy/components/prometheus/prometheus.gen.yaml want/1.prometheus.gen.yaml
       >             --- deploy/components/prometheus/prometheus.gen.yaml
       >             +++ want/1.prometheus.gen.yaml
       >             @@ -815,7 +815,6 @@
       >              spec:
       >                ports:
       >                - name: http
       >             -    nodePort: 0
       >                  port: 8080
       >                  protocol: TCP
       >                  targetPort: 8080
       >
       >             FAIL: tests/v1alpha5/guides/helm.txt:28: deploy/components/prometheus/prometheus.gen.yaml and want/1.prometheus.gen.yaml differ
       >
       > FAIL
       > FAIL github.com/holos-run/holos/cmd/holos    7.836s
       > FAIL
```
