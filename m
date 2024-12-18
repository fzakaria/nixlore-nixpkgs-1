From: "laggron42" <laggron42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sphinxcontrib-trio: init at 1.1.2
Date: Wed, 18 Dec 2024 16:50:50 +0000
Message-ID: <296880.rc1890552691@nixpkgs.nixlore.dev>
In-Reply-To: <296880.rc1889818557@nixpkgs.nixlore.dev>
References: <296880@nixpkgs.nixlore.dev> <296880.rc1889818557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296880#discussion_r1890552691
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-trio/default.nix b/pkgs/development/python-modules/sphinxcontrib-trio/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  dependencies = [ sphinx ];
> +

I got the tests to run locally, but it fails because of [this known issue](https://github.com/python-trio/sphinxcontrib-trio/issues/260), what should I do?

Full output
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f0j2hhgpdxq6dkwsyipvz8glslpw1vaj-sphinxcontrib-trio-1.1.2.tar.gz
source root is sphinxcontrib-trio-1.1.2
setting SOURCE_DATE_EPOCH to timestamp 1588610654 of file sphinxcontrib-trio-1.1.2/sphinxcontrib_trio.egg-info/SOURCES.txt
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
writing sphinxcontrib_trio.egg-info/PKG-INFO
writing dependency_links to sphinxcontrib_trio.egg-info/dependency_links.txt
writing requirements to sphinxcontrib_trio.egg-info/requires.txt
writing top-level names to sphinxcontrib_trio.egg-info/top_level.txt
reading manifest file 'sphinxcontrib_trio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/build'
adding license file 'LICENSE'
adding license file 'LICENSE.APACHE2'
adding license file 'LICENSE.MIT'
writing manifest file 'sphinxcontrib_trio.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/sphinxcontrib_trio
copying sphinxcontrib_trio/_version.py -> build/lib/sphinxcontrib_trio
copying sphinxcontrib_trio/__init__.py -> build/lib/sphinxcontrib_trio
installing to build/bdist.macosx-11.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-11.0-arm64/wheel
creating build/bdist.macosx-11.0-arm64/wheel/sphinxcontrib_trio
copying build/lib/sphinxcontrib_trio/_version.py -> build/bdist.macosx-11.0-arm64/wheel/./sphinxcontrib_trio
copying build/lib/sphinxcontrib_trio/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/./sphinxcontrib_trio
running install_egg_info
running egg_info
writing sphinxcontrib_trio.egg-info/PKG-INFO
writing dependency_links to sphinxcontrib_trio.egg-info/dependency_links.txt
writing requirements to sphinxcontrib_trio.egg-info/requires.txt
writing top-level names to sphinxcontrib_trio.egg-info/top_level.txt
reading manifest file 'sphinxcontrib_trio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/build'
adding license file 'LICENSE'
adding license file 'LICENSE.APACHE2'
adding license file 'LICENSE.MIT'
writing manifest file 'sphinxcontrib_trio.egg-info/SOURCES.txt'
Copying sphinxcontrib_trio.egg-info to build/bdist.macosx-11.0-arm64/wheel/./sphinxcontrib_trio-1.1.2-py3.12.egg-info
running install_scripts
creating build/bdist.macosx-11.0-arm64/wheel/sphinxcontrib_trio-1.1.2.dist-info/WHEEL
creating '/private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/sphinxcontrib-trio-1.1.2/dist/.tmp-9xqrtv8t/sphinxcontrib_trio-1.1.2-py3-none-any.whl' and adding 'build/bdist.macosx-11.0-arm64/wheel' to it
adding 'sphinxcontrib_trio/__init__.py'
adding 'sphinxcontrib_trio/_version.py'
adding 'sphinxcontrib_trio-1.1.2.dist-info/LICENSE'
adding 'sphinxcontrib_trio-1.1.2.dist-info/LICENSE.APACHE2'
adding 'sphinxcontrib_trio-1.1.2.dist-info/LICENSE.MIT'
adding 'sphinxcontrib_trio-1.1.2.dist-info/METADATA'
adding 'sphinxcontrib_trio-1.1.2.dist-info/WHEEL'
adding 'sphinxcontrib_trio-1.1.2.dist-info/top_level.txt'
adding 'sphinxcontrib_trio-1.1.2.dist-info/RECORD'
removing build/bdist.macosx-11.0-arm64/wheel
Successfully built sphinxcontrib_trio-1.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinxcontrib_trio-1.1.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed sphinxcontrib_trio-1.1.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/ in /nix/store/pm43nrasa5ykgg3f5yrvj7v5bydan2sh-python3.12-sphinxcontrib-trio-1.1.2...
patching script interpreter paths in /nix/store/pm43nrasa5ykgg3f5yrvj7v5bydan2sh-python3.12-sphinxcontrib-trio-1.1.2
stripping (with command strip and flags -S) in  /nix/store/pm43nrasa5ykgg3f5yrvj7v5bydan2sh-python3.12-sphinxcontrib-trio-1.1.2/lib
checking for references to /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/ in /nix/store/cfriqm9d75ijxr1pvj1wk1blh1w98r8v-python3.12-sphinxcontrib-trio-1.1.2-dist...
patching script interpreter paths in /nix/store/cfriqm9d75ijxr1pvj1wk1blh1w98r8v-python3.12-sphinxcontrib-trio-1.1.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sphinxcontrib_trio
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/sphinxcontrib-trio-1.1.2
collecting ... 
collected 3 items                                                              

tests/test_sphinxcontrib_trio.py .F.                                     [100%]

=================================== FAILURES ===================================
_______________________________ test_end_to_end ________________________________

tmpdir = local('/private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/pytest-of-_nixbld1/pytest-0/test_end_to_end0')

    def[39;49;00m test_end_to_end[39;49;00m(tmpdir):[39;49;00m
        shutil.copytree(str[39;49;00m(Path(__file__[39;49;00m).parent / "[39;49;00mtest-docs-source[39;49;00m"[39;49;00m),[39;49;00m
                        str[39;49;00m(tmpdir / "[39;49;00mtest-docs-source[39;49;00m"[39;49;00m))[39;49;00m
        subprocess.run([39;49;00m
            ["[39;49;00msphinx-build[39;49;00m"[39;49;00m, "[39;49;00m-v[39;49;00m"[39;49;00m, "[39;49;00m-nW[39;49;00m"[39;49;00m, "[39;49;00m-nb[39;49;00m"[39;49;00m, "[39;49;00mhtml[39;49;00m"[39;49;00m,[39;49;00m
             str[39;49;00m(tmpdir / "[39;49;00mtest-docs-source[39;49;00m"[39;49;00m), str[39;49;00m(tmpdir / "[39;49;00mout[39;49;00m"[39;49;00m)])[39;49;00m
    [39;49;00m
        tree = lxml.html.parse(str[39;49;00m(tmpdir / "[39;49;00mout[39;49;00m"[39;49;00m / "[39;49;00mtest.html[39;49;00m"[39;49;00m)).getroot()[39;49;00m
    [39;49;00m
        def[39;49;00m do_html_test[39;49;00m(node, *, expect_match):[39;49;00m
            original_content = node.text_content()[39;49;00m
            print[39;49;00m("[39;49;00m\n[39;49;00m-- test case --[39;49;00m\n[39;49;00m"[39;49;00m, lxml.html.tostring(node, encoding="[39;49;00municode[39;49;00m"[39;49;00m))[39;49;00m
    [39;49;00m
            check_tags = node.cssselect("[39;49;00m.highlight-none[39;49;00m"[39;49;00m)[39;49;00m
            checks = [][39;49;00m
            for[39;49;00m tag in[39;49;00m check_tags:[39;49;00m
                text = tag.text_content().strip()[39;49;00m
                # lxml normalizes &nbsp to the unicode \xa0, so we do the same[39;49;00m[39;49;00m
                text = text.replace("[39;49;00m&nbsp;[39;49;00m"[39;49;00m, "[39;49;00m\xa0[39;49;00m"[39;49;00m)[39;49;00m
                checks.append(text)[39;49;00m
                tag.drop_tree()[39;49;00m
    [39;49;00m
            # make sure we removed the tests from the top-level node, to avoid[39;49;00m[39;49;00m
            # potential false positives matching on the tests themselves![39;49;00m[39;49;00m
            assert[39;49;00m len[39;49;00m(node.text_content()) < len[39;49;00m(original_content)[39;49;00m
            assert[39;49;00m checks[39;49;00m
    [39;49;00m
            test_content = lxml.html.tostring(node, encoding="[39;49;00municode[39;49;00m"[39;49;00m)[39;49;00m
            # some versions of sphinx (>= 1.6) replace "..." with the ellipsis[39;49;00m[39;49;00m
            # character \u2026. Normalize back to "..." for comparison[39;49;00m[39;49;00m
            # purposes.[39;49;00m[39;49;00m
            test_content = test_content.replace("[39;49;00m\u2026[39;49;00m"[39;49;00m, "[39;49;00m...[39;49;00m"[39;49;00m)[39;49;00m
            for[39;49;00m check in[39;49;00m checks:[39;49;00m
                try[39;49;00m:[39;49;00m
                    if[39;49;00m expect_match:[39;49;00m
                        assert[39;49;00m re.search(check, test_content) is[39;49;00m not[39;49;00m None[39;49;00m[39;49;00m
                    else[39;49;00m:[39;49;00m
                        assert[39;49;00m re.search(check, test_content) is[39;49;00m None[39;49;00m[39;49;00m
                except[39;49;00m AssertionError[39;49;00m:[39;49;00m
                    print[39;49;00m("[39;49;00mfailed check[39;49;00m"[39;49;00m)[39;49;00m
                    print[39;49;00m()[39;49;00m
                    print[39;49;00m(repr[39;49;00m(check))[39;49;00m
                    print[39;49;00m()[39;49;00m
                    print[39;49;00m("[39;49;00mfailed test_content[39;49;00m"[39;49;00m)[39;49;00m
                    print[39;49;00m()[39;49;00m
                    print[39;49;00m(repr[39;49;00m(test_content))[39;49;00m
                    raise[39;49;00m[39;49;00m
    [39;49;00m
        print[39;49;00m("[39;49;00m\n[39;49;00m-- NEGATIVE (WARNING) TESTS --[39;49;00m\n[39;49;00m"[39;49;00m)[39;49;00m
    [39;49;00m
        for[39;49;00m warning in[39;49;00m tree.cssselect("[39;49;00m.warning[39;49;00m"[39;49;00m):[39;49;00m
            do_html_test(warning, expect_match=False[39;49;00m)[39;49;00m
    [39;49;00m
        print[39;49;00m("[39;49;00m\n[39;49;00m-- POSITIVE (NOTE) TESTS --[39;49;00m\n[39;49;00m"[39;49;00m)[39;49;00m
    [39;49;00m
        for[39;49;00m note in[39;49;00m tree.cssselect("[39;49;00m.note[39;49;00m"[39;49;00m):[39;49;00m
>           do_html_test(note, expect_match=True[39;49;00m)[39;49;00m

tests/test_sphinxcontrib_trio.py:241: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

node = <Element div at 0x104304f00>

    def[39;49;00m do_html_test[39;49;00m(node, *, expect_match):[39;49;00m
        original_content = node.text_content()[39;49;00m
        print[39;49;00m("[39;49;00m\n[39;49;00m-- test case --[39;49;00m\n[39;49;00m"[39;49;00m, lxml.html.tostring(node, encoding="[39;49;00municode[39;49;00m"[39;49;00m))[39;49;00m
    [39;49;00m
        check_tags = node.cssselect("[39;49;00m.highlight-none[39;49;00m"[39;49;00m)[39;49;00m
        checks = [][39;49;00m
        for[39;49;00m tag in[39;49;00m check_tags:[39;49;00m
            text = tag.text_content().strip()[39;49;00m
            # lxml normalizes &nbsp to the unicode \xa0, so we do the same[39;49;00m[39;49;00m
            text = text.replace("[39;49;00m&nbsp;[39;49;00m"[39;49;00m, "[39;49;00m\xa0[39;49;00m"[39;49;00m)[39;49;00m
            checks.append(text)[39;49;00m
            tag.drop_tree()[39;49;00m
    [39;49;00m
        # make sure we removed the tests from the top-level node, to avoid[39;49;00m[39;49;00m
        # potential false positives matching on the tests themselves![39;49;00m[39;49;00m
        assert[39;49;00m len[39;49;00m(node.text_content()) < len[39;49;00m(original_content)[39;49;00m
        assert[39;49;00m checks[39;49;00m
    [39;49;00m
        test_content = lxml.html.tostring(node, encoding="[39;49;00municode[39;49;00m"[39;49;00m)[39;49;00m
        # some versions of sphinx (>= 1.6) replace "..." with the ellipsis[39;49;00m[39;49;00m
        # character \u2026. Normalize back to "..." for comparison[39;49;00m[39;49;00m
        # purposes.[39;49;00m[39;49;00m
        test_content = test_content.replace("[39;49;00m\u2026[39;49;00m"[39;49;00m, "[39;49;00m...[39;49;00m"[39;49;00m)[39;49;00m
        for[39;49;00m check in[39;49;00m checks:[39;49;00m
            try[39;49;00m:[39;49;00m
                if[39;49;00m expect_match:[39;49;00m
>                   assert[39;49;00m re.search(check, test_content) is[39;49;00m not[39;49;00m None[39;49;00m[39;49;00m
E                   assert None is not None
E                    +  where None = <function search at 0x1024e0b80>('<em class="property">await </em><code class="(sig-name )?descname">foo</code>', '<div class="admonition note">\n<p class="admonition-title">Note</p>\n<dl class="py function">\n<dt class="sig sig-obj... class="n"><span class="pre">bar</span></span></em><span class="sig-paren">)</span></dt>\n<dd></dd></dl>\n\n\n</div>\n')
E                    +    where <function search at 0x1024e0b80> = re.search

tests/test_sphinxcontrib_trio.py:220: AssertionError
----------------------------- Captured stdout call -----------------------------
Running Sphinx v7.4.7
loading translations [en]... locale_dir /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/pytest-of-_nixbld1/pytest-0/test_end_to_end0/test-docs-source/locales/en/LC_MESSAGES does not exist
locale_dir /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/pytest-of-_nixbld1/pytest-0/test_end_to_end0/test-docs-source/locales/en/LC_MESSAGES does not exist
done
making output directory... done
Converting `source_suffix = '.rst'` to `source_suffix = {'.rst': 'restructuredtext'}`.
locale_dir /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/pytest-of-_nixbld1/pytest-0/test_end_to_end0/test-docs-source/locales/en/LC_MESSAGES does not exist
[autosummary] generating autosummary for: test.rst
[autosummary] generating autosummary for: /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/pytest-of-_nixbld1/pytest-0/test_end_to_end0/test-docs-source/autodoc_examples.autosummary_me.rst
locale_dir /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/pytest-of-_nixbld1/pytest-0/test_end_to_end0/test-docs-source/locales/en/LC_MESSAGES does not exist
building [mo]: targets for 0 po files that are out of date
writing output... 
building [html]: targets for 1 source files that are out of date
updating environment: locale_dir /private/tmp/nix-build-python3.12-sphinxcontrib-trio-1.1.2.drv-0/pytest-of-_nixbld1/pytest-0/test_end_to_end0/test-docs-source/locales/en/LC_MESSAGES does not exist
[new config] 2 added, 0 changed, 0 removed
reading sources... [ 50%] autodoc_examples.autosummary_me
reading sources... [100%] test

looking for now-outdated files... none found
pickling environment... done
checking consistency... done
preparing documents... done
copying assets... 
copying static files... done
copying extra files... done
copying assets: done
writing output... [ 50%] autodoc_examples.autosummary_me
writing output... [100%] test

generating indices... genindex py-modindex done
writing additional pages... search done
dumping search index in English (code: en)... done
dumping object inventory... done
build succeeded.

The HTML pages are in ../pytest-of-_nixbld1/pytest-0/test_end_to_end0/out.

-- NEGATIVE (WARNING) TESTS --


-- test case --
 <div class="admonition warning">
<p class="admonition-title">Warning</p>
<dl class="py function">
<dt class="sig sig-object py">
<span class="sig-name descname"><span class="pre">foo</span></span><span class="sig-paren">(</span><em class="sig-param"><span class="n"><span class="pre">bar</span></span></em><span class="sig-paren">)</span></dt>
<dd></dd></dl>

<div class="highlight-none notranslate"><div class="highlight"><pre><span></span>&lt;em class="property"&gt;await &lt;/em&gt;&lt;code class="(sig-name )?descname"&gt;foo&lt;/code&gt;
</pre></div>
</div>
</div>


-- test case --
 <div class="admonition warning">
<p class="admonition-title">Warning</p>
<dl class="py function">
<dt class="sig sig-object py">
<span class="sig-prename descclassname"><span class="pre">autodoc_examples.</span></span><span class="sig-name descname"><span class="pre">basic</span></span><span class="sig-paren">(</span><span class="sig-paren">)</span></dt>
<dd></dd></dl>

<div class="highlight-none notranslate"><div class="highlight"><pre><span></span>&lt;/em&gt;&lt;code class="(sig-name )?descname"&gt;basic&lt;/code&gt;
</pre></div>
</div>
</div>


-- test case --
 <div class="admonition warning">
<p class="admonition-title">Warning</p>
<dl class="py class">
<dt class="sig sig-object py">
<em class="property"><span class="pre">class</span><span class="w"> </span></em><span class="sig-prename descclassname"><span class="pre">autodoc_examples.</span></span><span class="sig-name descname"><span class="pre">ExampleInheritedSubclass</span></span></dt>
<dd><dl class="py method">
<dt class="sig sig-object py">
<span class="sig-name descname"><span class="pre">a_syncmethod</span></span><span class="sig-paren">(</span><span class="sig-paren">)</span></dt>
<dd></dd></dl>

<dl class="py method">
<dt class="sig sig-object py">
<span class="sig-name descname"><span class="pre">b_syncmethod</span></span><span class="sig-paren">(</span><span class="sig-paren">)</span></dt>
<dd></dd></dl>

<dl class="py method">
<dt class="sig sig-object py">
<em class="property"><span class="pre">await</span> </em><span class="sig-name descname"><span class="pre">c_asyncmethod</span></span><span class="sig-paren">(</span><span class="sig-paren">)</span></dt>
<dd></dd></dl>

<dl class="py method">
<dt class="sig sig-object py">
<em class="property"><span class="pre">await</span> </em><span class="sig-name descname"><span class="pre">d_asyncmethod</span></span><span class="sig-paren">(</span><span class="sig-paren">)</span></dt>
<dd></dd></dl>

</dd></dl>

<div class="highlight-none notranslate"><div class="highlight"><pre><span></span>&lt;em class="property"&gt;await &lt;/em&gt;&lt;code class="(sig-name )?descname"&gt;a_syncmethod&lt;/code&gt;
</pre></div>
</div>
<div class="highlight-none notranslate"><div class="highlight"><pre><span></span>&lt;em class="property"&gt;await &lt;/em&gt;&lt;code class="(sig-name )?descname"&gt;b_syncmethod&lt;/code&gt;
</pre></div>
</div>
</div>


-- test case --
 <div class="admonition warning">
<p class="admonition-title">Warning</p>
<dl class="py function">
<dt class="sig sig-object py">
<span class="sig-prename descclassname"><span class="pre">autodoc_examples.</span></span><span class="sig-name descname"><span class="pre">gen</span></span><span class="sig-paren">(</span><span class="sig-paren">)</span></dt>
<dd></dd></dl>

<div class="highlight-none notranslate"><div class="highlight"><pre><span></span>for
</pre></div>
</div>
</div>


-- POSITIVE (NOTE) TESTS --


-- test case --
 <div class="admonition note">
<p class="admonition-title">Note</p>
<dl class="py function">
<dt class="sig sig-object py">
<em class="property"><span class="pre">await</span> </em><span class="sig-name descname"><span class="pre">foo</span></span><span class="sig-paren">(</span><em class="sig-param"><span class="n"><span class="pre">bar</span></span></em><span class="sig-paren">)</span></dt>
<dd></dd></dl>

<div class="highlight-none notranslate"><div class="highlight"><pre><span></span>&lt;em class="property"&gt;await &lt;/em&gt;&lt;code class="(sig-name )?descname"&gt;foo&lt;/code&gt;
</pre></div>
</div>
</div>

failed check

'<em class="property">await </em><code class="(sig-name )?descname">foo</code>'

failed test_content

'<div class="admonition note">\n<p class="admonition-title">Note</p>\n<dl class="py function">\n<dt class="sig sig-object py">\n<em class="property"><span class="pre">await</span> </em><span class="sig-name descname"><span class="pre">foo</span></span><span class="sig-paren">(</span><em class="sig-param"><span class="n"><span class="pre">bar</span></span></em><span class="sig-paren">)</span></dt>\n<dd></dd></dl>\n\n\n</div>\n'
=========================== short test summary info ============================
FAILED tests/test_sphinxcontrib_trio.py::test_end_to_end - assert None is not None
========================= 1 failed, 2 passed in 0.98s ==========================
```
