From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: init at 0.4.9
Date: Sat, 21 Jun 2025 16:25:33 +0000
Message-ID: <418057.rc2160077568@nixpkgs.nixlore.dev>
In-Reply-To: <418057.rc2156426332@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev> <418057.rc2156426332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057#discussion_r2160077568
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tombi-toml";
> +    repo = "tombi";
> +    rev = "v${version}";
> +    sha256 = "sha256-2516aT6zaI5bntjjJ/p/yk0gWW6fzixQx5ESs29aS6Q=";
> +  };
> +
> +  # Tests relies on the presence of network

These tests failed:

```
>     de::tests::test_deserialize_map
>     de::tests::test_deserialize_mixed_type_array
>     de::tests::test_deserialize_nested_struct
>     de::tests::test_deserialize_numeric_boundaries
>     de::tests::test_deserialize_option
>     de::tests::test_deserialize_special_characters
>     de::tests::test_deserialize_struct
>     de::tests::test_empty_tombi_config
>     document::tests::test_array_of_tables_serialization
>     document::tests::test_complex_nested_structures_serialization
>     document::tests::test_date_time_serialization
>     document::tests::test_document_serialization
>     document::tests::test_nested_tables_serialization
>     ser::tests::test_builder_with_schema_store_cargo_dependencies
>     ser::tests::test_serialize_array
>     ser::tests::test_serialize_datetime
>     ser::tests::test_serialize_enum
>     ser::tests::test_serialize_map
>     ser::tests::test_serialize_nested_struct
>     ser::tests::test_serialize_option
>     ser::tests::test_serialize_struct
```

And when I disabled them, some other tests failed in their transitive dependencies after which I just disabled it entirely. That being said, I have been using the built binary for a week or so now without any issues.
