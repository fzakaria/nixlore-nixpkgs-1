From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: 0.5.20 -> 0.6.3
Date: Sat, 31 May 2025 20:27:29 +0000
Message-ID: <410882.c2925698761@nixpkgs.nixlore.dev>
In-Reply-To: <410882@nixpkgs.nixlore.dev>
References: <410882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410882#issuecomment-2925698761
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `open-webui`
```
Found duplicated packages in closure for dependency 'fastapi':
  fastapi 0.115.12 (/nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
  fastapi 0.115.12 (/nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12
Found duplicated packages in closure for dependency 'starlette':
  starlette 0.45.3 (/nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3
  starlette 0.46.1 (/nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1
Found duplicated packages in closure for dependency 'opentelemetry_instrumentation_fastapi':
  opentelemetry_instrumentation_fastapi 0.52b1 (/nix/store/dnwri37psbrm1p1kh780s6ksdslv1g4d-python3.12-opentelemetry-instrumentation-fastapi-0.52b1)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/dnwri37psbrm1p1kh780s6ksdslv1g4d-python3.12-opentelemetry-instrumentation-fastapi-0.52b1
  opentelemetry_instrumentation_fastapi 0.52b1 (/nix/store/k3nj9npk6ifrdqmf9xdyidmqkjz9ylk1-python3.12-opentelemetry-instrumentation-fastapi-0.52b1)
    dependency chain:
      this derivation: /nix/store/hj1ag947x5prpsan5d0w3qlj712mq7lr-open-webui-0.6.13
      ...depending on: /nix/store/k3nj9npk6ifrdqmf9xdyidmqkjz9ylk1-python3.12-opentelemetry-instrumentation-fastapi-0.52b1

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```

and `private-gpt`:
```
Found duplicated packages in closure for dependency 'fastapi':
  fastapi 0.115.12 (/nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12)
    dependency chain:
      this derivation: /nix/store/6mhi12k8928r91ifjfxhapbvk7fnhrf6-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12
  fastapi 0.115.12 (/nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12)
    dependency chain:
      this derivation: /nix/store/6mhi12k8928r91ifjfxhapbvk7fnhrf6-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/p5s0p4fycbngl2q3rjm07wx5809y8igl-python3.12-llama-index-vector-stores-chroma-0.4.1
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
Found duplicated packages in closure for dependency 'starlette':
  starlette 0.46.1 (/nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1)
    dependency chain:
      this derivation: /nix/store/6mhi12k8928r91ifjfxhapbvk7fnhrf6-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/gzlsxhxc2xniqj64l96kpxc3yy775j98-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/0621la8na8wa4yqxg8s3mhghwrsghbpw-python3.12-starlette-0.46.1
  starlette 0.45.3 (/nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3)
    dependency chain:
      this derivation: /nix/store/6mhi12k8928r91ifjfxhapbvk7fnhrf6-python3.12-private-gpt-0.6.2
      ...depending on: /nix/store/p5s0p4fycbngl2q3rjm07wx5809y8igl-python3.12-llama-index-vector-stores-chroma-0.4.1
      ...depending on: /nix/store/ix1n2wifqh4vdm30gbcw0hvypivh0qqc-python3.12-chromadb-0.6.3
      ...depending on: /nix/store/3jvpgs5j6sig26zb5cpsy7jinlg7k3wj-python3.12-fastapi-0.115.12
      ...depending on: /nix/store/gxwzvbyba0lsa90d92vff9g1q8yf8p5x-python3.12-starlette-0.45.3
```
