From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 16:13:17 +0000
Message-ID: <350098.rc1811023826@nixpkgs.nixlore.dev>
In-Reply-To: <350098.rc1810997354@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev> <350098.rc1810997354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#discussion_r1811023826
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -1,322 +1,324 @@
> [...]
> +      # Require docker
> +      "test_get_requirements_section_pyproject"
> +      "test_local_custom_env"
> +      "test_local_custom_port"
> +      "test_local_default"
> +
> +      # Expects python binary to be named `python3` but nix provides `python3.12`
> +      # AssertionError: assert ['python3.12', 'main.py'] == ['python3', 'main.py']

I know, this is weird. But I confirm that these tests fails:
```
_______________________ test_get_entrypoint[wandb_core] ________________________
[gw0] linux -- Python 3.12.6 /nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/bin/python3.12

    @pytest.mark.skipif(
        platform.system() == "Windows",
        reason="python exec name is different on windows",
    )
    def test_get_entrypoint():
        dir = tempfile.TemporaryDirectory().name
        job_source = "artifact"
        builder = _configure_job_builder_for_partial(dir, job_source)
    
        metadata = {"python": "3.9.11", "codePathLocal": "main.py", "_partial": "v0"}
    
        program_relpath = builder._get_program_relpath(job_source, metadata)
        entrypoint = builder._get_entrypoint(program_relpath, metadata)
>       assert entrypoint == ["python3", "main.py"]
E       AssertionError: assert ['python3.12', 'main.py'] == ['python3', 'main.py']
E         
E         At index 0 diff: 'python3.12' != 'python3'
E         
E         Full diff:
E           [
E         -     'python3',
E         +     'python3.12',
E         ?             +++
E               'main.py',
E           ]

/build/source/tests/unit_tests/test_launch/test_create_job.py:126: AssertionError
```
