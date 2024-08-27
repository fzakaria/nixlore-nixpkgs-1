From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.0.0 -> 2.1.0
Date: Tue, 27 Aug 2024 21:33:01 +0000
Message-ID: <337405.c2313617903@nixpkgs.nixlore.dev>
In-Reply-To: <337405@nixpkgs.nixlore.dev>
References: <337405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337405#issuecomment-2313617903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pyopencl` will need to be marked as broken on `aarch64-darwin`:
```
[18/18] Linking CXX shared module _cl.cpython-311-darwin.so
FAILED: _cl.cpython-311-darwin.so 
: && /nix/store/gj5jfkr5y5s95vhgvh5hzq70p8dzhw57-clang-wrapper-16.0.6/bin/clang++ -O3 -DNDEBUG  -bundle -Wl,-headerpad_max_install_names -Wl,@/nix/store/71j9ydx7rzpjj6y59bjyv2ha9cqmxxcl-python3.11-nanobind-2.1.0/lib/python3.>
Undefined symbols for architecture arm64:
  "_clCloneKernel", referenced from:
      pyopencl::kernel::clone() in wrap_cl_part_2.cpp.o
  "_clCreateCommandQueueWithProperties", referenced from:
      pyopencl::command_queue::command_queue(pyopencl::context const&, pyopencl::device const*, nanobind::object) in wrap_cl_part_1.cpp.o
  "_clCreatePipe", referenced from:
      pyopencl::create_pipe(pyopencl::pipe*, pyopencl::context const&, unsigned long long, unsigned int, unsigned int, nanobind::sequence) in wrap_cl_part_2.cpp.o
  "_clCreateProgramWithIL", referenced from:
      pyopencl::create_program_with_il(pyopencl::context&, nanobind::bytes const&) in wrap_cl_part_2.cpp.o
  "_clCreateSamplerWithProperties", referenced from:
      pyopencl::sampler::sampler(pyopencl::context const&, nanobind::sequence) in wrap_cl_part_2.cpp.o
      pyopencl::sampler::sampler(pyopencl::context const&, bool, unsigned int, unsigned int) in wrap_cl_part_2.cpp.o
  "_clEnqueueSVMFree", referenced from:
      pyopencl::svm_allocation::release() in wrap_cl_part_2.cpp.o
      pyopencl::svm_allocation::enqueue_release(pyopencl::command_queue*, nanobind::object) in wrap_cl_part_2.cpp.o
      pyopencl::svm_allocator::free(pyopencl::svm_held_pointer&&) in wrap_mempool.cpp.o
  "_clEnqueueSVMMap", referenced from:
      pyopencl::enqueue_svm_map(pyopencl::command_queue&, unsigned int, unsigned long long, pyopencl::svm_pointer&, nanobind::object, nanobind::object) in wrap_cl_part_2.cpp.o
  "_clEnqueueSVMMemFill", referenced from:
      pyopencl::enqueue_svm_memfill(pyopencl::command_queue&, pyopencl::svm_pointer&, nanobind::object, nanobind::object, nanobind::object) in wrap_cl_part_2.cpp.o
  "_clEnqueueSVMMemcpy", referenced from:
      pyopencl::enqueue_svm_memcpy(pyopencl::command_queue&, unsigned int, pyopencl::svm_pointer&, pyopencl::svm_pointer&, nanobind::object, nanobind::object) in wrap_cl_part_2.cpp.o
  "_clEnqueueSVMMigrateMem", referenced from:
      pyopencl::enqueue_svm_migratemem(pyopencl::command_queue&, nanobind::sequence, unsigned long long, nanobind::object) in wrap_cl_part_2.cpp.o
  "_clEnqueueSVMUnmap", referenced from:
      pyopencl::enqueue_svm_unmap(pyopencl::command_queue&, pyopencl::svm_pointer&, nanobind::object) in wrap_cl_part_2.cpp.o
  "_clGetDeviceAndHostTimer", referenced from:
      pyopencl::device::device_and_host_timer() const in wrap_cl_part_1.cpp.o
  "_clGetHostTimer", referenced from:
      pyopencl::device::host_timer() const in wrap_cl_part_1.cpp.o
  "_clGetKernelSubGroupInfo", referenced from:
      pyopencl::kernel::get_sub_group_info(pyopencl::device const&, unsigned int, nanobind::object) in wrap_cl_part_2.cpp.o
  "_clGetPipeInfo", referenced from:
      pyopencl::pipe::get_pipe_info(unsigned int) const in wrap_cl_part_2.cpp.o
  "_clSVMAlloc", referenced from:
      pyopencl::svm_allocation::svm_allocation(nanobind::ref<pyopencl::context> const&, unsigned long, unsigned int, unsigned long long, pyopencl::command_queue const*) in wrap_cl_part_2.cpp.o
      pyopencl::svm_allocator::allocate(unsigned long) in wrap_mempool.cpp.o
  "_clSVMFree", referenced from:
      pyopencl::svm_allocation::release() in wrap_cl_part_2.cpp.o
      pyopencl::svm_allocator::free(pyopencl::svm_held_pointer&&) in wrap_mempool.cpp.o
  "_clSetDefaultDeviceCommandQueue", referenced from:
      pyopencl::context::set_default_device_command_queue(pyopencl::device const&, pyopencl::command_queue const&) in wrap_cl_part_1.cpp.o
  "_clSetKernelArgSVMPointer", referenced from:
      pyopencl::kernel::set_arg_svm(unsigned int, pyopencl::svm_pointer const&) in wrap_cl_part_2.cpp.o
  "_clSetProgramSpecializationConstant", referenced from:
      pyopencl::program::set_specialization_constant(unsigned int, nanobind::object) in wrap_cl_part_2.cpp.o
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.

*** CMake build failed
