From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-proto: use protobuf4
Date: Thu, 17 Oct 2024 21:41:04 +0000
Message-ID: <349365.c2420652939@nixpkgs.nixlore.dev>
In-Reply-To: <349365@nixpkgs.nixlore.dev>
References: <349365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349365#issuecomment-2420652939
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a number of dependencies on this package have issues building after this change, giving errors like this:

```
found duplicated packages in closure for dependency 'protobuf': 
  protobuf 5.28.2 (/nix/store/3sgy4wi9zab1j5cpb595aw12d7qjkbkc-python3.12-protobuf-5.28.2)
    dependency chain:
      this derivation: /nix/store/qrqbppkxh0mcz5cbpac303mjvfsrfrp8-python3.12-opentelemetry-exporter-otlp-proto-grpc-1.26.0
      ...depending on: /nix/store/dgsq8gik07pmdxsc51rv145rck0j4z61-python3.12-googleapis-common-protos-1.63.1
      ...depending on: /nix/store/3sgy4wi9zab1j5cpb595aw12d7qjkbkc-python3.12-protobuf-5.28.2
  protobuf 4.25.4 (/nix/store/7q447r8za2233grairjgkrr6al49v0ql-python3.12-protobuf-4.25.4)
    dependency chain:
      this derivation: /nix/store/qrqbppkxh0mcz5cbpac303mjvfsrfrp8-python3.12-opentelemetry-exporter-otlp-proto-grpc-1.26.0
      ...depending on: /nix/store/73scs999mwv61ilb9wczbhy4p3cvnpra-python3.12-opentelemetry-exporter-otlp-proto-common-1.26.0
      ...depending on: /nix/store/nx5z9i75d0sawd5p5d6djm52gr45fxpg-python3.12-opentelemetry-proto-1.26.0
      ...depending on: /nix/store/7q447r8za2233grairjgkrr6al49v0ql-python3.12-protobuf-4.25.4
```
