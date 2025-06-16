From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snapcraft: 8.9.2 -> 8.9.4
Date: Mon, 16 Jun 2025 13:02:36 +0000
Message-ID: <416454.c2976574082@nixpkgs.nixlore.dev>
In-Reply-To: <416454@nixpkgs.nixlore.dev>
References: <416454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416454#issuecomment-2976574082
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we get better output for that, still some tests failing:
```
=================================== FAILURES ===================================
__________________________ test_process_grammar_full ___________________________

grammar_app_full = <craft_application.application.Application object at 0xfffff18d1ca0>

    @pytest.mark.usefixtures("enable_overlay")
    def test_process_grammar_full(grammar_app_full):
        """Test that the nearly all grammar is processed correctly.

        The following fields are not included due to not able to be tested in this context:
        - parse-info
        """
>       project = grammar_app_full.get_project()

tests/unit/test_application.py:2016:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
craft_application/application.py:414: in get_project
    self.__project = self.app.ProjectClass.from_yaml_data(yaml_data, project_path)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

cls = <class 'craft_application.models.project.Project'>
data = {'base': 'ubuntu@24.04', 'name': 'myproject', 'parts': {'mypart': {'after': [], 'build-attributes': [], 'build-environ...64': {'build-for': ['riscv64'],>
filepath = PosixPath('/build/pytest-of-nixbld/pytest-0/test_process_grammar_full0/testcraft.yaml')

    @classmethod
    def from_yaml_data(cls, data: dict[str, Any], filepath: pathlib.Path) -> Self:
        """Instantiate this model from already-loaded YAML data.

        :param data: The dict of model properties.
        :param filepath: The filepath corresponding to ``data``, for error reporting.
        """
        try:
            return cls.unmarshal(data)
        except pydantic.ValidationError as err:
            cls.transform_pydantic_error(err)
>           raise errors.CraftValidationError.from_pydantic(
                err,
                file_name=filepath.name,
                doc_slug=cls.model_reference_slug(),
                logpath_report=False,
            ) from None
E           craft_application.errors.CraftValidationError: Bad testcraft.yaml content:
E           - 'plugin' not defined (in field 'parts.mypart')

craft_application/models/base.py:82: CraftValidationError
------------------------------ Captured log setup ------------------------------
WARNING  root:features.py:42 deleting current features configuration
---------------------------- Captured log teardown -----------------------------
WARNING  root:features.py:42 deleting current features configuration
=========================== short test summary info ============================
FAILED tests/unit/test_application.py::test_process_grammar_full - craft_application.errors.CraftValidationError: Bad testcraft.yaml content:
- 'plugin' not defined (in field 'parts.mypart')
================ 1 failed, 1839 passed, 30 deselected in 17.34s ================
```
If you need more logs, let me know.
