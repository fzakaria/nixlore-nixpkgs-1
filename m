From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyter-collaboration: 3.1.0 -> 4.0.2; fix tests
Date: Mon, 12 May 2025 21:13:23 +0000
Message-ID: <406100.c2874114801@nixpkgs.nixlore.dev>
In-Reply-To: <406100@nixpkgs.nixlore.dev>
References: <406100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406100#issuecomment-2874114801
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some failures in the darwin sandbox (`jupyter-collaboration`):
```
=========================== short test summary info ============================
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_default_settings - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_settings_should_disable_rtc - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_settings_should_change_file_poll - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_settings_should_change_document_cleanup - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_settings_should_change_save_delay - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_settings_should_change_ystore_class - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_document_ttl_from_settings - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_get_document_file[True] - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_get_document_file[False] - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_get_document_notebook[True] - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_get_document_notebook[False] - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_get_document_file_copy_is_independent - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_documents.py::test_dirty - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_documents.py::test_room_concurrent_initialization - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_documents.py::test_room_sequential_opening - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_session_handler_should_create_session_id - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_session_handler_should_respond_with_session_id - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_session_handler_should_respond_with_not_found - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_room_handler_doc_client_should_connect - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_fork_handler - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_rooms.py::test_should_initialize_document_room_from_store - PermissionError: [Errno 1] Operation not permitted
ERROR ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_rooms.py::test_should_overwrite_the_store - PermissionError: [Errno 1] Operation not permitted
=================== 6 passed, 1 warning, 24 errors in 1.82s ====================
```
