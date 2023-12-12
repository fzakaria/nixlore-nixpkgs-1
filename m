From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.19.4 -> 0.20.2, python311Packages.transformers: 4.36.1 -> 4.36.2
Date: Tue, 12 Dec 2023 04:48:36 +0000
Message-ID: <273538.c1851295489@nixpkgs.nixlore.dev>
In-Reply-To: <273538@nixpkgs.nixlore.dev>
References: <273538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273538#issuecomment-1851295489
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running a nixpkgs review
lightgbm fails with a wrong version of gcc, so that is unrelated
```
  132 | #error -- unsupported GNU version! gcc versions later than 11 are not
 supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this ver
sion check; however, using an unsupported host compiler may cause compilation failure or
 incorrect run time execution. Use at your own risk.
       >         |  ^~~~~
```
I get a real failure in gradio, that will have to be handled
```
iled with exit code 1;
       last 25 log lines:
       >     warnings.warn(
       >
       > test/test_processing_utils.py::TestAudioPreprocessing::test_convert_to_16_bit_w
av
       >   /build/gradio-3.44.3/gradio/processing_utils.py:183: UserWarning: Trying to c
onvert audio automatically from float32 to 16-bit int format.
       >     warnings.warn(warning.format(data.dtype))
       >
       > test/test_routes.py::TestRoutes::test_same_named_predict_route
       > test/test_routes.py::TestRoutes::test_multiple_renamed
       >   /build/gradio-3.44.3/gradio/blocks.py:277: UserWarning: api_name p already ex
ists, using p_1
       >     warnings.warn(f"api_name {api_name} already exists, using {api_name_}")
       >
       > test/test_routes.py::TestRoutes::test_multiple_renamed
       >   /build/gradio-3.44.3/gradio/blocks.py:277: UserWarning: api_name p_1 already
exists, using p_1_1
       >     warnings.warn(f"api_name {api_name} already exists, using {api_name_}")
       >
       > test/test_routes.py::TestAuthenticatedRoutes::test_post_login
       >   /build/gradio-3.44.3/test/test_routes.py:455: GradioDeprecationWarning: The `
       >     app, _, _ = io.launch(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ===========================
       > FAILED test/test_theme_sharing.py::TestGetThemeAssets::test_get_theme_assets -
       > !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!
       > = 1 failed, 297 passed, 38 deselected, 130 xfailed, 133 warnings in 85.26s (0:0
       > /nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 1553: pop_
       For full logs, run 'nix log /nix/store/4fy3xdh91v0w5r6qm2qz90c3y7xvm821-python3.1
bazel-build-jaxlib> [692 / 5,643] Compiling src/bfbs_gen_nim.cpp [for tool]; 3s local ..
. (6 actions running)
bazel-build-jaxlib> [684 / 5,574] Compiling src/google/protobuf/wrappers.pb.cc; 2s local
 ... (6 actions, 5 running)
gradio> test/test_queueing.py ........................                           [ 78%]
gradio> test/test_reload.py xxxx                                                 [ 79%]
bazel-build-jaxlib> [693 / 5,643] Compiling src/bfbs_gen_nim.cpp [for tool]; 4s local ..
. (6 actions running)
bazel-build-jaxlib> [688 / 5,574] Compiling llvm/lib/Support/Signals.cpp [for tool]; 1s
local ... (6 actions running)
bazel-build-jaxlib> [697 / 5,643] Compiling src/bfbs_gen_nim.cpp [for tool]; 5s local ..
. (6 actions running)
bazel-build-jaxlib> [689 / 5,574] Compiling llvm/lib/Support/Signals.cpp [for tool]; 2s
local ... (6 actions running)
bazel-build-jaxlib> [702 / 5,643] Compiling llvm/lib/Support/Signals.cpp [for tool]; 1s
local ... (6 actions, 5 running)
bazel-build-jaxlib> [692 / 5,574] Compiling src/idl_gen_ts.cpp [for tool]; 3s local ...
(6 actions, 5 running)
bazel-build-jaxlib> [704 / 5,643] Compiling llvm/lib/Support/Signals.cpp [for tool]; 2s
local ... (6 actions, 5 running)
bazel-build-jaxlib> [694 / 5,574] Compiling src/idl_gen_ts.cpp [for tool]; 5s local ...
(6 actions, 5 running)
bazel-build-jaxlib> [708 / 5,643] Compiling src/google/protobuf/wire_format.cc; 3s local
 ... (6 actions, 5 running)
bazel-build-jaxlib> [697 / 5,574] Compiling src/idl_gen_ts.cpp [for tool]; 6s local ...
(6 actions, 5 running)
bazel-build-jaxlib> [710 / 5,643] Compiling llvm/lib/Support/ScopedPrinter.cpp [for tool
]; 2s local ... (6 actions, 5 running)
bazel-build-jaxlib> [699 / 5,574] Compiling src/idl_gen_ts.cpp [for tool]; 7s local ...
(6 actions, 5 running)
bazel-build-jaxlib> [714 / 5,643] Compiling src/google/protobuf/util/type_resolver_util.
cc; 1s local ... (6 actions running)
bazel-build-jaxlib> [705 / 5,574] Compiling src/idl_gen_cpp.cpp [for tool]; 8s local ...
 (6 actions, 5 running)
gradio> test/test_routes.py xxxxxxxxxxxxxxxxxxxxx...xxxxxxxxxxxx                 [ 87%]
bazel-build-jaxlib> [719 / 5,643] Compiling src/flatc.cpp [for tool]; 2s local ... (6 ac
tions, 5 running)
bazel-build-jaxlib> [708 / 5,574] Compiling src/idl_gen_cpp.cpp [for tool]; 9s local ...
 (6 actions running)
gradio> test/test_theme_sharing.py .......F
gradio>
gradio> =================================== FAILURES ===================================
gradio> ___________________ TestGetThemeAssets.test_get_theme_assets ___________________
gradio>
gradio> self = <test.test_theme_sharing.TestGetThemeAssets object at 0x7ffeb4c0ad40>
gradio>
gradio>     def test_get_theme_assets(self):
gradio> >       space_info = huggingface_hub.hf_api.SpaceInfo(
gradio>             id="freddyaboulton/dracula",
gradio>             siblings=[
gradio>                 {
gradio>                     "blob_id": None,
gradio>                     "lfs": None,
gradio>                     "rfilename": "themes/theme_schema@0.1.0.json",
gradio>                     "size": None,
gradio>                 },
gradio>                 {
gradio>                     "blob_id": None,
gradio>                     "lfs": None,
gradio>                     "rfilename": "themes/theme_schema@0.1.1.json",
gradio>                     "size": None,
gradio>                 },
gradio>                 {
gradio>                     "blob_id": None,
gradio>                     "lfs": None,
gradio>                     "rfilename": "themes/theme_schema@0.2.5.json",
gradio>                     "size": None,
gradio>                 },
gradio>                 {
gradio>                     "blob_id": None,
gradio>                     "lfs": None,
gradio>                     "rfilename": "themes/theme_schema@1.5.9.json",
gradio>                     "size": None,
gradio>                 },
gradio>             ],
gradio>             tags=["gradio-theme", "gradio"],
gradio>         )
gradio>
gradio> test/test_theme_sharing.py:214:
gradio> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
gradio>
gradio> self = <[AttributeError("'SpaceInfo' object has no attribute 'private'") raised
gradio> kwargs = {'siblings': [{'blob_id': None, 'lfs': None, 'rfilename': 'themes/theme
gradio> last_modified = None
gradio>
gradio>     def __init__(self, **kwargs):
gradio>         self.id = kwargs.pop("id")
gradio>         self.author = kwargs.pop("author", None)
gradio>         self.sha = kwargs.pop("sha", None)
gradio>         last_modified = kwargs.pop("lastModified", None) or kwargs.pop("last_mod
gradio>         self.last_modified = parse_datetime(last_modified) if last_modified else
gradio> >       self.private = kwargs.pop("private")
gradio> E       KeyError: 'private'
gradio>
gradio> /nix/store/531vlrvaqnyj7rqkmjvsl6skcy1vmsvh-python3.10-huggingface-hub-0.19.4/li
gradio> =============================== warnings summary ===============================
gradio> gradio/analytics.py:11
gradio>   /build/gradio-3.44.3/gradio/analytics.py:11: DeprecationWarning: The distutils
gradio>     from distutils.version import StrictVersion
gradio>
gradio> ../../nix/store/4a4p13z33yj8clcj68naqqjqazawf2yf-python3.10-pytest-7.4.3/lib/pyt
gradio>   /nix/store/4a4p13z33yj8clcj68naqqjqazawf2yf-python3.10-pytest-7.4.3/lib/python
gradio>
gradio>     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
gradio>
gradio> test/test_blocks.py::TestBlocksMethods::test_load_from_config
gradio>   /build/gradio-3.44.3/test/test_blocks.py:163: GradioUnusedKwargWarning: You ha
gradio>     demo2 = gr.Blocks.from_config(config1, [update], "https://fake.hf.space")
gradio>
gradio> test/test_blocks.py::TestBlocksMethods::test_initiated_analytics
gradio>   /nix/store/4a4p13z33yj8clcj68naqqjqazawf2yf-python3.10-pytest-7.4.3/lib/python
gradio>
gradio>   Traceback (most recent call last):
gradio>     File "/nix/store/l8d6q4y9cvp2d5qf2sxxj072668bfcjr-python3-3.10.13/lib/python
gradio>       self.run()
gradio>     File "/nix/store/l8d6q4y9cvp2d5qf2sxxj072668bfcjr-python3-3.10.13/lib/python
gradio>       self._target(*self._args, **self._kwargs)
gradio>     File "/build/gradio-3.44.3/gradio/analytics.py", line 94, in version_check
gradio>       latest_pkg_version = requests.get(url=PKG_VERSION_URL, timeout=3).json()[
gradio>     File "/build/gradio-3.44.3/test/conftest.py", line 104, in deny_network_acce
gradio>       raise NixNetworkAccessDeniedError
gradio>   test.conftest.NixNetworkAccessDeniedError
gradio>
gradio>     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
gradio>
gradio> test/test_blocks.py::TestBlocksMethods::test_launch_analytics_does_not_error_wit
gradio>   /nix/store/4a4p13z33yj8clcj68naqqjqazawf2yf-python3.10-pytest-7.4.3/lib/python
gradio>
gradio>   Traceback (most recent call last):
gradio>     File "/nix/store/l8d6q4y9cvp2d5qf2sxxj072668bfcjr-python3-3.10.13/lib/python
gradio>       self.run()
gradio>     File "/nix/store/l8d6q4y9cvp2d5qf2sxxj072668bfcjr-python3-3.10.13/lib/python
gradio>       self._target(*self._args, **self._kwargs)
gradio>     File "/build/gradio-3.44.3/gradio/analytics.py", line 94, in version_check
gradio>       latest_pkg_version = requests.get(url=PKG_VERSION_URL, timeout=3).json()[
gradio>     File "/build/gradio-3.44.3/test/conftest.py", line 104, in deny_network_acce
gradio>       raise NixNetworkAccessDeniedError
gradio>   test.conftest.NixNetworkAccessDeniedError
gradio>
gradio>     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
gradio>
gradio> test/test_blocks.py::TestTempFile::test_no_empty_video_files
gradio>   /build/gradio-3.44.3/test/test_blocks.py:521: GradioUnusedKwargWarning: You ha
gradio>     demo = gr.Interface(lambda x: x, gr.Video(type="file"), gr.Video())
gradio>
gradio> test/test_blocks.py::TestComponentsInBlocks::test_io_components_attach_load_even
gradio> test/test_blocks.py::TestBlocksPostprocessing::test_blocks_do_not_filter_none_va
gradio>   /build/gradio-3.44.3/gradio/components/login_button.py:58: UserWarning: LoginB
gradio>     warnings.warn(
gradio>
gradio> test/test_blocks.py::TestComponentsInBlocks::test_io_components_attach_load_even
gradio> test/test_blocks.py::TestComponentsInBlocks::test_get_load_events
gradio> test/test_blocks.py::TestBlocksPostprocessing::test_blocks_do_not_filter_none_va
gradio>   /build/gradio-3.44.3/gradio/oauth.py:113: UserWarning: Gradio does not support
gradio>     warnings.warn(
gradio>
gradio> test/test_blocks.py::TestBlocksPostprocessing::test_error_raised_if_num_outputs_
gradio>   /build/gradio-3.44.3/gradio/utils.py:776: UserWarning: Expected 2 arguments fo
gradio>     warnings.warn(
gradio>
gradio> test/test_blocks.py::TestBlocksPostprocessing::test_error_raised_if_num_outputs_
gradio>   /build/gradio-3.44.3/gradio/utils.py:780: UserWarning: Expected at least 2 arg
gradio>     warnings.warn(
gradio>
gradio> test/test_blocks.py::TestRender::test_no_error
gradio> test/test_blocks.py::TestRender::test_no_error_if_state_rendered_multiple_times
gradio>   /build/gradio-3.44.3/gradio/blocks.py:956: UserWarning: api_name predict alrea
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestRadio::test_component_functions
gradio>   /build/gradio-3.44.3/test/test_components.py:556: GradioUnusedKwargWarning: Yo
gradio>     radio_input = gr.Radio(
gradio>
gradio> test/test_components.py::TestDropdown::test_component_functions
gradio>   /build/gradio-3.44.3/gradio/components/dropdown.py:238: UserWarning: The value
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestDropdown::test_component_functions
gradio>   /build/gradio-3.44.3/gradio/components/dropdown.py:238: UserWarning: The value
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestDropdown::test_component_functions
gradio>   /build/gradio-3.44.3/gradio/components/dropdown.py:238: UserWarning: The value
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestDropdown::test_component_functions
gradio>   /build/gradio-3.44.3/gradio/components/dropdown.py:238: UserWarning: The value
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestDropdown::test_component_functions
gradio>   /build/gradio-3.44.3/gradio/components/dropdown.py:238: UserWarning: The value
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestDropdown::test_component_functions
gradio>   /build/gradio-3.44.3/gradio/components/dropdown.py:238: UserWarning: The value
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py: 2 warnings
gradio> test/test_helpers.py: 1 warning
gradio> test/test_processing_utils.py: 74 warnings
gradio>   /build/gradio-3.44.3/gradio/processing_utils.py:260: DeprecationWarning: `np.b
gradio>     np.bool8: (False, True),  # type: ignore
gradio>
gradio> test/test_components.py::TestAudio::test_component_functions
gradio> test/test_processing_utils.py::TestAudioPreprocessing::test_convert_to_16_bit_wa
gradio>   /build/gradio-3.44.3/gradio/processing_utils.py:183: UserWarning: Trying to co
gradio>     warnings.warn(warning.format(data.dtype))
gradio>
gradio> test/test_components.py::TestAudio::test_audio_preprocess_can_be_read_by_scipy
gradio>   /build/gradio-3.44.3/gradio/processing_utils.py:188: UserWarning: Trying to co
gradio>     warnings.warn(warning.format(data.dtype))
gradio>
gradio> test/test_components.py::TestVideo::test_video_postprocess_converts_to_playable_
gradio> test/test_components.py::TestVideo::test_video_postprocess_converts_to_playable_
gradio>   /build/gradio-3.44.3/gradio/components/video.py:334: UserWarning: Video does n
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestLinePlot::test_color_encoding
gradio> test/test_components.py::TestLinePlot::test_two_encodings
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_lineplot_accepts_fn_as_value
gradio>   /nix/store/fxblq9gf0viqm68n3wpm8ra8lyp24yz6-python3.10-altair-5.2.0/lib/python
gradio>      Use 'selection_point()' or 'selection_interval()' instead; these functions
gradio>     warnings.warn(message, AltairDeprecationWarning, stacklevel=1)
gradio>
gradio> test/test_components.py::TestLinePlot::test_color_encoding
gradio> test/test_components.py::TestLinePlot::test_two_encodings
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_lineplot_accepts_fn_as_value
gradio>   /nix/store/fxblq9gf0viqm68n3wpm8ra8lyp24yz6-python3.10-altair-5.2.0/lib/python
gradio>           combined and should be specified using "selection_point()".
gradio>     warnings.warn(
gradio>
gradio> test/test_components.py::TestLinePlot::test_color_encoding
gradio> test/test_components.py::TestLinePlot::test_two_encodings
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_legend_position
gradio> test/test_components.py::TestLinePlot::test_lineplot_accepts_fn_as_value
gradio>   /nix/store/fxblq9gf0viqm68n3wpm8ra8lyp24yz6-python3.10-altair-5.2.0/lib/python
gradio>     warnings.warn(message, AltairDeprecationWarning, stacklevel=1)
gradio>
gradio> test/test_external.py::TestLoadInterface::test_question_answering
gradio>   /build/gradio-3.44.3/test/test_external.py:46: GradioDeprecationWarning: gr.Bl
gradio>     interface = gr.Blocks.load(
gradio>
gradio> test/test_external.py::TestLoadInterface::test_image_classification_model
gradio>   /build/gradio-3.44.3/test/test_external.py:199: GradioDeprecationWarning: gr.B
gradio>     io = gr.Blocks.load(name="models/google/vit-base-patch16-224")
gradio>
gradio> test/test_external.py::TestLoadInterface::test_translation_model
gradio>   /build/gradio-3.44.3/test/test_external.py:207: GradioDeprecationWarning: gr.B
gradio>     io = gr.Blocks.load(name="models/t5-base")
gradio>
gradio> test/test_external.py::test_raise_value_error_when_api_name_invalid
gradio>   /build/gradio-3.44.3/test/test_external.py:479: GradioDeprecationWarning: gr.B
gradio>     demo = gr.Blocks.load(name="spaces/gradio/hello_world")
gradio>
gradio> test/test_external.py::test_use_api_name_in_call_method
gradio>   /build/gradio-3.44.3/test/test_external.py:485: GradioDeprecationWarning: gr.B
gradio>     demo = gr.Blocks.load(name="spaces/gradio/hello_world")
gradio>
gradio> test/test_helpers.py::TestProcessExamples::test_raise_helpful_error_message_if_providing_partial_examples
gradio>   /build/gradio-3.44.3/gradio/helpers.py:223: UserWarning: Examples are being cached but not all input components have example values. This may result in an exception being thrown by your function. If you do get an error while caching examples, make sure all of your inputs have example values for all of your examples or you provide default values for those particular parameters in your function.
gradio>     warnings.warn(
gradio>
gradio> test/test_processing_utils.py::TestAudioPreprocessing::test_convert_to_16_bit_wav
gradio>   /build/gradio-3.44.3/gradio/processing_utils.py:183: UserWarning: Trying to convert audio automatically from float32 to 16-bit int format.
gradio>     warnings.warn(warning.format(data.dtype))
gradio>
```
