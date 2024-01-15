From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Mon, 15 Jan 2024 17:31:14 +0000
Message-ID: <281183.c1892560630@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1892560630
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently tests fail:
```
=========================== short test summary info ============================
FAILED azure/cli/core/tests/test_cloud.py::TestCloud::test_cloud_is_registered - AssertionError: False is not true
FAILED azure/cli/core/tests/test_cloud.py::TestCloud::test_get_active_cloud_name_default - AssertionError: 'AzureCloud' != 'TestCloud'
FAILED azure/cli/core/tests/test_cloud.py::TestCloud::test_get_clouds_concurrent - azure.cli.core.cloud.CloudNotRegisteredException: The cloud 'AzureCloud' is...
FAILED azure/cli/core/tests/test_cloud.py::TestCloud::test_get_known_clouds - azure.cli.core.cloud.CloudNotRegisteredException: The cloud 'AzureCloud' is...
FAILED azure/cli/core/tests/test_cloud.py::TestCloud::test_modify_known_cloud - azure.cli.core.cloud.CloudNotRegisteredException: The cloud 'AzureCloud' is...
FAILED azure/cli/core/tests/test_cloud.py::TestCloud::test_remove_known_cloud - azure.cli.core.cloud.CloudNotRegisteredException: The cloud 'AzureCloud' is...
FAILED azure/cli/core/tests/test_cloud.py::TestCloud::test_switch_active_cloud - azure.cli.core.cloud.CloudNotRegisteredException: The cloud 'AzureGermanClo...
FAILED azure/cli/core/tests/test_extension.py::TestExtensions::test_add_extension_with_preview - AttributeError: 'NoneType' object has no attribute 'startswith'
FAILED azure/cli/core/tests/test_extension.py::TestExtensions::test_add_extension_without_preview - AttributeError: 'NoneType' object has no attribute 'startswith'
FAILED azure/cli/core/tests/test_extension.py::TestExtensions::test_add_list_show_preview_extension - AttributeError: 'NoneType' object has no attribute 'startswith'
FAILED azure/cli/core/tests/test_extension.py::TestExtensions::test_add_preview_extension_by_default - AttributeError: 'NoneType' object has no attribute 'startswith'
FAILED azure/cli/core/tests/test_extension.py::TestExtensions::test_update_extension_with_preview - AttributeError: 'NoneType' object has no attribute 'startswith'
========== 12 failed, 236 passed, 3 deselected, 22 warnings in 3.67s ===========
```

I'll need to investigate if these were added in the release. The fix commit builds.

Edit: Not sure what the problem is with these tests, test_cloud.py wasn't touched for 2 years: https://github.com/Azure/azure-cli/blob/dev/src/azure-cli-core/azure/cli/core/tests/test_cloud.py
any idea @AkechiShiro @fabaff ?
