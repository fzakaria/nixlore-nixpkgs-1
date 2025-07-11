From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-doc-gen: init at 0.5.0
Date: Fri, 11 Jul 2025 08:22:19 +0000
Message-ID: <414240.c3061199699@nixpkgs.nixlore.dev>
In-Reply-To: <414240@nixpkgs.nixlore.dev>
References: <414240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414240#issuecomment-3061199699
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `panic: open Chart.yaml: no such file or directory`
```
❯ chart-doc-gen 
panic: open : no such file or directory

goroutine 1 [running]:
main.main()
	kubepack.dev/chart-doc-gen/main.go:51 +0xd4b
```
This is the intended behavior @emaryn, the binary requires you to specify the parameters for all the required files, as specified in the docs. This is the same behavior if you execute it manually with `go run kubepack.dev/chart-doc-gen@v0.5.0`.

Looking at the docs: https://pkg.go.dev/kubepack.dev/chart-doc-gen#section-readme

chart-doc-gen takes a [doc.yaml](https://github.com/kubepack/chart-doc-gen/blob/v0.5.0/testdata/doc.yaml) file and fills it with a values table auto generated from a [chart values file](https://github.com/kubepack/chart-doc-gen/blob/v0.5.0/testdata/values.yaml). Then it renders to stdout a README.md file based on [readme template](https://github.com/kubepack/chart-doc-gen/blob/v0.5.0/templates/readme.tpl).

Example of this running properly if you pass it the parameters correctly (you can test the same command yourself by cloning the https://github.com/sysdiglabs/charts repository):
```
❯ chart-doc-gen -c charts/cloud-connector/Chart.yaml -d charts/cloud-connector/doc.yaml -t charts/cloud-connector/README.tpl -v charts/cloud-connector/values.yaml | head
<!--

DO NOT MODIFY THIS FILE MANUALLY!!

IT'S AUTO-GENERATED vía README.tpl with pre-comit plugin
this is under construction so it must be launched manually

in the project root, run:
$ pre-commit install
```
