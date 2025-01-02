From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 14:55:30 +0000
Message-ID: <370254.rc1900958819@nixpkgs.nixlore.dev>
In-Reply-To: <370254.patch.18b2cec48b38@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.patch.18b2cec48b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900958819
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/libcifpp.patch b/pkgs/by-name/al/alphafold3/libcifpp.patch
> @@ -0,0 +1,27 @@
> [...]
> ++++ b/src/alphafold3/model/mkdssp_pybind.cc
> +@@ -31,8 +31,7 @@ void RegisterModuleMkdssp(pybind11::module m) {
> +   bool found = false;
> +   for (const auto& py_path : paths) {
> +     auto path_str =
> +-        std::filesystem::path(py::cast<absl::string_view>(py_path)) /
> +-        "share/libcifpp/components.cif";
> ++        std::filesystem::path("@libcifpp@/share/libcifpp/components.cif");

substituteInPlace --replace-fail would do that in a more generic way. No need to maintain patches at each bump!
